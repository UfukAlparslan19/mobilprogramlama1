import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/token.dart';
import 'package:analyzer/dart/ast/visitor.dart';

/// Bir fonksiyon gövdesinde hangi adlara başvurulduğu ve hangilerinin
/// yeniden atandığı. Çözümleme (resolution) olmadığı için AD tabanlıdır:
/// gölgeleme (shadowing) durumunda kural yanlış pozitif vermek yerine
/// bulguyu kaçırır.
class BodyUsage {
  BodyUsage._(this.referencedNames, this.reassignedNames);

  factory BodyUsage.of(FunctionBody body) {
    final collector = _UsageCollector();
    body.accept(collector);
    return BodyUsage._(collector.referenced, collector.reassigned);
  }

  /// Gövdede `SimpleIdentifier` olarak geçen tüm adlar (okuma, yazma,
  /// özellik adı, adlandırılmış argüman etiketi... hepsi temkinli sayılır).
  final Set<String> referencedNames;

  /// `=`, `+=`, `++`, `--`, desen ataması veya `for (x in ...)` ile yeniden
  /// atanan adlar.
  final Set<String> reassignedNames;
}

class _UsageCollector extends RecursiveAstVisitor<void> {
  final referenced = <String>{};
  final reassigned = <String>{};

  @override
  void visitSimpleIdentifier(SimpleIdentifier node) {
    referenced.add(node.name);
    super.visitSimpleIdentifier(node);
  }

  @override
  void visitAssignmentExpression(AssignmentExpression node) {
    final target = node.leftHandSide;
    if (target is SimpleIdentifier) reassigned.add(target.name);
    super.visitAssignmentExpression(node);
  }

  @override
  void visitPrefixExpression(PrefixExpression node) {
    _checkIncrement(node.operator, node.operand);
    super.visitPrefixExpression(node);
  }

  @override
  void visitPostfixExpression(PostfixExpression node) {
    _checkIncrement(node.operator, node.operand);
    super.visitPostfixExpression(node);
  }

  @override
  void visitForEachPartsWithIdentifier(ForEachPartsWithIdentifier node) {
    reassigned.add(node.identifier.name);
    super.visitForEachPartsWithIdentifier(node);
  }

  @override
  void visitAssignedVariablePattern(AssignedVariablePattern node) {
    reassigned.add(node.name.lexeme);
    referenced.add(node.name.lexeme);
    super.visitAssignedVariablePattern(node);
  }

  void _checkIncrement(Token operator, Expression operand) {
    final type = operator.type;
    if ((type == TokenType.PLUS_PLUS || type == TokenType.MINUS_MINUS) &&
        operand is SimpleIdentifier) {
      reassigned.add(operand.name);
    }
  }
}
