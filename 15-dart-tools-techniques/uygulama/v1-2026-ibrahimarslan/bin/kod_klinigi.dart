/// Dart Kod Kliniği — komut satırı aracı.
///
/// Uygulamadaki motorun aynısını terminalden çalıştırır (saf Dart; Flutter
/// içe aktarmaz, bu yüzden `dart compile exe` ile derlenebilir):
///
/// ```
/// dart run bin/kod_klinigi.dart example/hastalar/sepet.dart --fatal-infos
/// dart compile exe bin/kod_klinigi.dart -o build/kod_klinigi
/// ```
library;

import 'dart:io';

import 'package:args/args.dart';
import 'package:kod_klinigi/src/engine/engine.dart';

const _usageExitCode = 64; // sysexits: EX_USAGE
const _noInputExitCode = 66; // sysexits: EX_NOINPUT

ArgParser _buildParser() => ArgParser()
  ..addFlag(
    'fix',
    negatable: false,
    help:
        "Otomatik düzeltmeleri uygula ('dart fix --apply' gibi). "
        'Dosyaya yazmaz; düzeltilmiş kodu ve özeti basar.',
  )
  ..addFlag(
    'format',
    negatable: false,
    help: "Kodu biçimlendirip bas ('dart format' gibi).",
  )
  ..addOption(
    'page-width',
    defaultsTo: '80',
    valueHelp: 'n',
    help: 'Biçimlendirme sayfa genişliği.',
  )
  ..addFlag(
    'fatal-infos',
    negatable: false,
    help: 'info düzeyindeki bulgular da başarısız saysın.',
  )
  ..addFlag(
    'fatal-warnings',
    defaultsTo: true,
    help: 'warning düzeyindeki bulgular başarısız saysın.',
  )
  ..addFlag(
    'yaml',
    negatable: false,
    help: 'Varsayılan yapılandırmanın analysis_options.yaml karşılığını bas.',
  )
  ..addFlag('help', abbr: 'h', negatable: false, help: 'Bu yardımı göster.');

void _printUsage(ArgParser parser, IOSink sink) {
  sink
    ..writeln('Dart Kod Kliniği — dart analyze / fix / format eğitim aracı.')
    ..writeln()
    ..writeln(
      'Kullanım: dart run bin/kod_klinigi.dart <dosya.dart> [seçenekler]',
    )
    ..writeln()
    ..writeln(parser.usage);
}

Future<void> main(List<String> arguments) async {
  final parser = _buildParser();
  final ArgResults args;
  try {
    args = parser.parse(arguments);
  } on FormatException catch (e) {
    stderr.writeln('Hata: ${e.message}\n');
    _printUsage(parser, stderr);
    exit(_usageExitCode);
  }

  if (args.flag('help')) {
    _printUsage(parser, stdout);
    exit(0);
  }

  final pageWidth = int.tryParse(args.option('page-width')!);
  if (pageWidth == null || pageWidth < 10) {
    stderr.writeln('Hata: --page-width bir tam sayı olmalı (en az 10).');
    exit(_usageExitCode);
  }

  const engine = ClinicEngine();
  final config = engine.defaultConfig().copyWith(
    fatalInfos: args.flag('fatal-infos'),
    fatalWarnings: args.flag('fatal-warnings'),
    pageWidth: pageWidth,
  );

  if (args.flag('yaml')) {
    stdout.write(engine.toAnalysisOptionsYaml(config));
    exit(0);
  }

  if (args.rest.length != 1) {
    stderr.writeln('Hata: muayene edilecek tek bir .dart dosyası verin.\n');
    _printUsage(parser, stderr);
    exit(_usageExitCode);
  }

  final path = args.rest.single;
  final file = File(path);
  if (!file.existsSync()) {
    stderr.writeln('Hata: dosya bulunamadı: $path');
    exit(_noInputExitCode);
  }
  final fileName = file.uri.pathSegments.last;
  var source = file.readAsStringSync();

  if (args.flag('fix')) {
    stdout.writeln('Tedavi ediliyor: $path ...');
    final result = engine.fix(source, config);
    source = result.fixedSource;
    if (!args.flag('format')) {
      stdout
        ..writeln()
        ..writeln('--- düzeltilmiş kod ---')
        ..write(source)
        ..writeln('--- özet ---');
    } else {
      stdout.writeln();
    }
    _printFixSummary(fileName, result);
    final after = engine.analyze(source, config);
    stdout.writeln(
      'Kalan: ${after.findings.length} sorun. '
      'Sağlık puanı: ${after.healthScore}/100'
      '  →  ${_verdict(after)}',
    );
    if (!args.flag('format')) exit(after.exitCode);
  }

  if (args.flag('format')) {
    final report = engine.analyze(source, config);
    try {
      final formatted = engine.format(source, pageWidth: pageWidth);
      stdout
        ..writeln()
        ..writeln('--- dart format (page_width: $pageWidth) ---')
        ..write(formatted);
    } on ClinicFormatException catch (e) {
      stderr.writeln(e.messageTr);
    }
    exit(report.exitCode);
  }

  stdout.writeln('Muayene ediliyor: $path ...');
  final report = engine.analyze(source, config);
  stdout.writeln();
  for (final f in report.findings) {
    stdout.writeln(
      '  ${f.severity.yamlName} - $fileName:${f.line}:${f.column} - '
      '${f.messageTr} - ${f.ruleId}',
    );
  }
  if (report.findings.isNotEmpty) stdout.writeln();
  if (report.ignoredByComment > 0) {
    stdout.writeln(
      '(${report.ignoredByComment} bulgu // ignore yorumlarıyla susturuldu.)',
    );
  }
  final count = report.findings.isEmpty
      ? 'Sorun bulunamadı.'
      : '${report.findings.length} sorun bulundu.';
  stdout.writeln(
    '$count Sağlık puanı: ${report.healthScore}/100  →  ${_verdict(report)}',
  );
  exit(report.exitCode);
}

String _verdict(AnalysisReport report) => report.failed
    ? 'BAŞARISIZ (çıkış kodu ${report.exitCode})'
    : 'BAŞARILI (çıkış kodu ${report.exitCode})';

void _printFixSummary(String fileName, FixReport result) {
  if (result.total == 0) {
    stdout.writeln('Uygulanacak düzeltme yok.');
    return;
  }
  stdout.writeln(fileName);
  result.appliedFixes.forEach((rule, n) {
    stdout.writeln('  $rule • $n düzeltme');
  });
  stdout.writeln('${result.total} düzeltme uygulandı (1 dosyada).');
}
