/// Tüm kuralları tek geçişte uygulayan AST ziyaretçisi.
///
/// Kurallar ÇÖZÜMLENMEMİŞ (unresolved) AST üzerinde, yalnızca sözdizimine
/// bakarak çalışır. İlke: yanlış pozitif vermektense bulguyu kaçır.
library;

import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/token.dart';
import 'package:analyzer/dart/ast/visitor.dart';

import '../source_edit.dart';
import 'body_usage.dart';
import 'raw_finding.dart';
import 'rule_catalog.dart';

/// [unit] üzerindeki tüm ham bulguları (açık/kapalı ayrımı yapmadan) toplar.
List<RawFinding> collectRawFindings(CompilationUnit unit, String source) {
  final visitor = RuleVisitor(source);
  unit.accept(visitor);
  return visitor.findings;
}

class RuleVisitor extends RecursiveAstVisitor<void> {
  RuleVisitor(this.source);

  final String source;
  final List<RawFinding> findings = [];
  final Map<FunctionBody, BodyUsage> _usageCache = {};

  static final _upperCamelCase = RegExp(r'^[_$]*[A-Z][A-Za-z0-9$]*$');

  // ---------------------------------------------------------------------
  // avoid_print
  // ---------------------------------------------------------------------
  @override
  void visitMethodInvocation(MethodInvocation node) {
    if (node.methodName.name == 'print' &&
        node.target == null &&
        !node.isCascaded) {
      _report(
        RuleIds.avoidPrint,
        node.methodName.offset,
        node.methodName.length,
        'print çağrısı üretim kodunda kullanılmamalı; '
        'bir loglama aracı tercih edin.',
        correction: "Örneğin 'package:logging' ile log.info(...) kullanın.",
      );
    }
    super.visitMethodInvocation(node);
  }

  // ---------------------------------------------------------------------
  // unnecessary_new
  // ---------------------------------------------------------------------
  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final keyword = node.keyword;
    if (keyword != null && keyword.keyword == Keyword.NEW) {
      final end = _skipWhitespace(keyword.end);
      _report(
        RuleIds.unnecessaryNew,
        keyword.offset,
        keyword.length,
        "Gereksiz 'new' anahtar sözcüğü; Dart 2'den beri yazılmasına "
        'gerek yok.',
        correction: "'new' sözcüğünü silin.",
        edits: [SourceEdit.delete(keyword.offset, end - keyword.offset)],
      );
    }
    super.visitInstanceCreationExpression(node);
  }

  // ---------------------------------------------------------------------
  // prefer_single_quotes
  // ---------------------------------------------------------------------
  @override
  void visitSimpleStringLiteral(SimpleStringLiteral node) {
    if (!node.isSingleQuoted && !node.isRaw && !node.isMultiline) {
      final lexeme = node.literal.lexeme;
      final contents = lexeme.substring(1, lexeme.length - 1);
      final safe = !contents.contains("'") && !contents.contains('"');
      _report(
        RuleIds.preferSingleQuotes,
        node.offset,
        node.length,
        'Dize sabitinde çift tırnak yerine tek tırnak kullanın.',
        correction: safe ? "'$contents' yazın." : null,
        edits: safe
            ? [SourceEdit(node.offset, node.length, "'$contents'")]
            : [],
        onlyIfFixable: true,
      );
    }
    super.visitSimpleStringLiteral(node);
  }

  @override
  void visitStringInterpolation(StringInterpolation node) {
    if (!node.isSingleQuoted && !node.isRaw && !node.isMultiline) {
      final text = source.substring(node.offset, node.end);
      final inner = text.substring(1, text.length - 1);
      // İç kısımda herhangi bir tırnak varsa (iç içe dize, kaçış) atla.
      if (!inner.contains("'") && !inner.contains('"')) {
        _report(
          RuleIds.preferSingleQuotes,
          node.offset,
          node.length,
          'Dize sabitinde çift tırnak yerine tek tırnak kullanın.',
          correction: 'Dış tırnakları tek tırnağa çevirin.',
          edits: [
            SourceEdit(node.offset, 1, "'"),
            SourceEdit(node.end - 1, 1, "'"),
          ],
        );
      }
    }
    super.visitStringInterpolation(node);
  }

  // ---------------------------------------------------------------------
  // avoid_init_to_null
  // ---------------------------------------------------------------------
  @override
  void visitVariableDeclaration(VariableDeclaration node) {
    final initializer = node.initializer;
    final list = node.parent;
    if (initializer is NullLiteral &&
        list is VariableDeclarationList &&
        !list.isConst &&
        !list.isFinal &&
        _isNullableOrUntyped(list.type)) {
      _report(
        RuleIds.avoidInitToNull,
        node.offset,
        node.length,
        "'${node.name.lexeme}' değişkenini null ile ilklendirmeyin; "
        'nullable değişkenler zaten null ile başlar.',
        correction: "' = null' kısmını silin.",
        edits: [
          SourceEdit.delete(node.name.end, initializer.end - node.name.end),
        ],
      );
    }
    super.visitVariableDeclaration(node);
  }

  bool _isNullableOrUntyped(TypeAnnotation? type) {
    if (type == null) return true; // `var x = null;`
    final text = source.substring(type.offset, type.end).trim();
    return text.endsWith('?') || text == 'dynamic';
  }

  // ---------------------------------------------------------------------
  // prefer_is_empty
  // ---------------------------------------------------------------------
  @override
  void visitBinaryExpression(BinaryExpression node) {
    _checkIsEmpty(node);
    super.visitBinaryExpression(node);
  }

  void _checkIsEmpty(BinaryExpression node) {
    final op = node.operator.lexeme;
    final leftTarget = _lengthTarget(node.leftOperand);
    final rightTarget = _lengthTarget(node.rightOperand);
    Expression? target;
    bool? empty;
    if (leftTarget != null) {
      final n = _intValue(node.rightOperand);
      target = leftTarget;
      empty = switch ((op, n)) {
        ('==', '0') || ('<', '1') || ('<=', '0') => true,
        ('!=', '0') || ('>', '0') || ('>=', '1') => false,
        _ => null,
      };
    } else if (rightTarget != null) {
      final n = _intValue(node.leftOperand);
      target = rightTarget;
      empty = switch ((op, n)) {
        ('==', '0') || ('>', '1') || ('>=', '0') => true,
        ('!=', '0') || ('<', '0') || ('<=', '1') => false,
        _ => null,
      };
    }
    if (target == null || empty == null) return;
    final getter = empty ? 'isEmpty' : 'isNotEmpty';
    final replacement =
        '${source.substring(target.offset, target.end)}.$getter';
    _report(
      RuleIds.preferIsEmpty,
      node.offset,
      node.length,
      "'length' ile karşılaştırmak yerine '$getter' kullanın.",
      correction: "'$replacement' yazın.",
      edits: [SourceEdit(node.offset, node.length, replacement)],
    );
  }

  /// `x.length` ise `x` ifadesini döndürür (null-aware / cascade hariç).
  Expression? _lengthTarget(Expression e) {
    if (e is PrefixedIdentifier && e.identifier.name == 'length') {
      return e.prefix;
    }
    if (e is PropertyAccess &&
        e.propertyName.name == 'length' &&
        !e.isCascaded &&
        !e.isNullAware) {
      return e.target;
    }
    return null;
  }

  String? _intValue(Expression e) =>
      e is IntegerLiteral ? e.literal.lexeme : null;

  // ---------------------------------------------------------------------
  // prefer_final_locals + unused_local_variable
  // ---------------------------------------------------------------------
  @override
  void visitVariableDeclarationStatement(VariableDeclarationStatement node) {
    final list = node.variables;
    final body = node.thisOrAncestorOfType<FunctionBody>();
    if (body != null) {
      final usage = _usageCache.putIfAbsent(body, () => BodyUsage.of(body));
      _checkFinalLocals(list, usage);
      _checkUnused(list, usage);
    }
    super.visitVariableDeclarationStatement(node);
  }

  void _checkFinalLocals(VariableDeclarationList list, BodyUsage usage) {
    final keyword = list.keyword;
    if (keyword == null ||
        keyword.keyword != Keyword.VAR ||
        list.lateKeyword != null) {
      return;
    }
    final neverReassigned = list.variables.every(
      (v) =>
          v.initializer != null &&
          !usage.reassignedNames.contains(v.name.lexeme),
    );
    if (!neverReassigned) return;
    final names = list.variables.map((v) => "'${v.name.lexeme}'").join(', ');
    final first = list.variables.first;
    _report(
      RuleIds.preferFinalLocals,
      first.offset,
      first.length,
      '$names hiç yeniden atanmıyor; var yerine final ile bildirin.',
      correction: "'var' yerine 'final' yazın.",
      edits: [SourceEdit(keyword.offset, keyword.length, 'final')],
    );
  }

  void _checkUnused(VariableDeclarationList list, BodyUsage usage) {
    for (final variable in list.variables) {
      final name = variable.name.lexeme;
      if (name.startsWith('_') || usage.referencedNames.contains(name)) {
        continue;
      }
      _report(
        RuleIds.unusedLocalVariable,
        variable.name.offset,
        variable.name.length,
        "'$name' yerel değişkeni hiç kullanılmıyor.",
        correction: 'Değişkeni silin ya da kullanın.',
      );
    }
  }

  // ---------------------------------------------------------------------
  // curly_braces_in_flow_control_structures
  // ---------------------------------------------------------------------
  @override
  void visitIfStatement(IfStatement node) {
    final thenStatement = node.thenStatement;
    final elseStatement = node.elseStatement;
    final elseKeyword = node.elseKeyword;
    final singleLine =
        elseStatement == null && !_containsNewline(node.offset, node.end);
    if (thenStatement is! Block && !singleLine) {
      // Gövdeden sonra `else` geliyorsa kapanış süslüsü `} else` olur.
      _reportCurly(
        'if',
        thenStatement,
        node.rightParenthesis.end,
        elseKeyword == null ? thenStatement.end : elseKeyword.offset,
        indentOf: node.ifKeyword.offset,
        trailing: elseKeyword == null ? '' : ' ',
      );
    }
    if (elseStatement != null &&
        elseKeyword != null &&
        elseStatement is! Block &&
        elseStatement is! IfStatement) {
      _reportCurly(
        'else',
        elseStatement,
        elseKeyword.end,
        elseStatement.end,
        indentOf: elseKeyword.offset,
      );
    }
    super.visitIfStatement(node);
  }

  @override
  void visitForStatement(ForStatement node) {
    final body = node.body;
    if (body is! Block && body is! EmptyStatement) {
      _reportCurly(
        'for',
        body,
        node.rightParenthesis.end,
        body.end,
        indentOf: node.forKeyword.offset,
      );
    }
    super.visitForStatement(node);
  }

  @override
  void visitWhileStatement(WhileStatement node) {
    final body = node.body;
    if (body is! Block && body is! EmptyStatement) {
      _reportCurly(
        'while',
        body,
        node.rightParenthesis.end,
        body.end,
        indentOf: node.whileKeyword.offset,
      );
    }
    super.visitWhileStatement(node);
  }

  @override
  void visitDoStatement(DoStatement node) {
    final body = node.body;
    if (body is! Block && body is! EmptyStatement) {
      _reportCurly(
        'do',
        body,
        node.doKeyword.end,
        node.whileKeyword.offset,
        indentOf: node.doKeyword.offset,
        trailing: ' ',
      );
    }
    super.visitDoStatement(node);
  }

  /// [replaceStart, replaceEnd) aralığını `{ ... }` bloğuyla değiştirir.
  /// Aralıkta gövde dışında yorum vb. varsa düzeltme önerilmez (bilgi
  /// kaybolmasın diye), yalnızca bulgu raporlanır.
  void _reportCurly(
    String construct,
    Statement body,
    int replaceStart,
    int replaceEnd, {
    required int indentOf,
    String trailing = '',
  }) {
    final before = source.substring(replaceStart, body.offset);
    final after = source.substring(body.end, replaceEnd);
    final safe = before.trim().isEmpty && after.trim().isEmpty;
    final indent = _indentOfLine(indentOf);
    final bodyText = source.substring(body.offset, body.end);
    _report(
      RuleIds.curlyBraces,
      body.offset,
      body.length,
      '$construct gövdesi süslü parantez { } içine alınmalı.',
      correction: 'Gövdeyi bir blok içine alın.',
      edits: safe
          ? [
              SourceEdit(
                replaceStart,
                replaceEnd - replaceStart,
                ' {\n$indent  $bodyText\n$indent}$trailing',
              ),
            ]
          : const [],
    );
  }

  // ---------------------------------------------------------------------
  // dead_code
  // ---------------------------------------------------------------------
  @override
  void visitBlock(Block node) {
    final statements = node.statements;
    for (var i = 0; i < statements.length - 1; i++) {
      if (_isTerminator(statements[i])) {
        final first = statements[i + 1];
        final last = statements.last;
        _report(
          RuleIds.deadCode,
          first.offset,
          last.end - first.offset,
          'Ölü kod: bu ifadeler asla çalışmaz, çünkü önlerinde '
          '${_terminatorName(statements[i])} var.',
          correction: 'Ölü kodu silin ya da akışı düzeltin.',
        );
        break;
      }
    }
    super.visitBlock(node);
  }

  bool _isTerminator(Statement s) =>
      s is ReturnStatement ||
      s is BreakStatement ||
      s is ContinueStatement ||
      (s is ExpressionStatement &&
          (s.expression is ThrowExpression ||
              s.expression is RethrowExpression));

  String _terminatorName(Statement s) => switch (s) {
    ReturnStatement() => "'return'",
    BreakStatement() => "'break'",
    ContinueStatement() => "'continue'",
    _ => "'throw'",
  };

  // ---------------------------------------------------------------------
  // camel_case_types
  // ---------------------------------------------------------------------
  @override
  void visitClassDeclaration(ClassDeclaration node) {
    _checkTypeName(node.namePart.typeName);
    super.visitClassDeclaration(node);
  }

  @override
  void visitEnumDeclaration(EnumDeclaration node) {
    _checkTypeName(node.namePart.typeName);
    super.visitEnumDeclaration(node);
  }

  @override
  void visitMixinDeclaration(MixinDeclaration node) {
    _checkTypeName(node.name);
    super.visitMixinDeclaration(node);
  }

  @override
  void visitExtensionTypeDeclaration(ExtensionTypeDeclaration node) {
    _checkTypeName(node.namePart.typeName);
    super.visitExtensionTypeDeclaration(node);
  }

  @override
  void visitClassTypeAlias(ClassTypeAlias node) {
    _checkTypeName(node.name);
    super.visitClassTypeAlias(node);
  }

  @override
  void visitGenericTypeAlias(GenericTypeAlias node) {
    _checkTypeName(node.name);
    super.visitGenericTypeAlias(node);
  }

  @override
  void visitFunctionTypeAlias(FunctionTypeAlias node) {
    _checkTypeName(node.name);
    super.visitFunctionTypeAlias(node);
  }

  void _checkTypeName(Token name) {
    final text = name.lexeme;
    if (name.isSynthetic || text.isEmpty || _upperCamelCase.hasMatch(text)) {
      return;
    }
    _report(
      RuleIds.camelCaseTypes,
      name.offset,
      name.length,
      "'$text' tür adı UpperCamelCase yazılmalı.",
      correction: "Örneğin '${_toUpperCamelCase(text)}' olarak adlandırın.",
    );
  }

  static String _toUpperCamelCase(String name) {
    final leading = RegExp(r'^_*').stringMatch(name) ?? '';
    final parts = name.substring(leading.length).split('_');
    final camel = parts
        .where((p) => p.isNotEmpty)
        .map((p) => p[0].toUpperCase() + p.substring(1))
        .join();
    return '$leading$camel';
  }

  // ---------------------------------------------------------------------
  // empty_catches
  // ---------------------------------------------------------------------
  @override
  void visitCatchClause(CatchClause node) {
    final body = node.body;
    // Real lint gibi: içinde açıklayıcı bir yorum varsa boş sayılmaz.
    if (body.statements.isEmpty &&
        body.rightBracket.precedingComments == null) {
      _report(
        RuleIds.emptyCatches,
        body.offset,
        body.length,
        'Boş catch bloğu hatayı sessizce yutar.',
        correction:
            'Hatayı işleyin/loglayın ya da neden yok sayıldığını '
            'bir yorumla açıklayın.',
      );
    }
    super.visitCatchClause(node);
  }

  // ---------------------------------------------------------------------
  // Yardımcılar
  // ---------------------------------------------------------------------
  void _report(
    String ruleId,
    int offset,
    int length,
    String message, {
    String? correction,
    List<SourceEdit> edits = const [],
    bool onlyIfFixable = false,
  }) {
    if (onlyIfFixable && edits.isEmpty) return;
    findings.add(
      RawFinding(
        ruleId: ruleId,
        offset: offset,
        length: length,
        messageTr: message,
        correctionTr: correction,
        edits: edits,
      ),
    );
  }

  int _skipWhitespace(int offset) {
    var i = offset;
    while (i < source.length && ' \t\r\n'.contains(source[i])) {
      i++;
    }
    return i;
  }

  bool _containsNewline(int start, int end) =>
      source.substring(start, end).contains('\n');

  String _indentOfLine(int offset) {
    final lineStart = source.lastIndexOf('\n', offset - 1) + 1;
    var i = lineStart;
    while (i < source.length && (source[i] == ' ' || source[i] == '\t')) {
      i++;
    }
    return source.substring(lineStart, i);
  }
}
