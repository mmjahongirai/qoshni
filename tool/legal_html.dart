// Writes assets/legal/*.md as plain web pages, which the stores link to.
//
//   dart tool/legal_html.dart build/web/legal
import 'dart:convert';
import 'dart:io';

const _languages = {'uz': "O'zbekcha", 'ru': 'Русский', 'en': 'English'};

void main(List<String> args) {
  final target = Directory(args.single)..createSync(recursive: true);
  for (final file in Directory('assets/legal').listSync().whereType<File>()) {
    final name = file.uri.pathSegments.last.replaceAll('.md', '');
    File('${target.path}/$name.html')
        .writeAsStringSync(legalHtml(name, file.readAsStringSync()));
  }
}

/// [name] is the file name without its ending, such as `privacy_uz`.
String legalHtml(String name, String text) {
  final cut = name.lastIndexOf('_');
  final document = name.substring(0, cut);
  final language = name.substring(cut + 1);
  final body = StringBuffer();
  var inList = false;
  var title = '';
  for (final raw in const LineSplitter().convert(text)) {
    final line = const HtmlEscape(HtmlEscapeMode.element).convert(raw.trim());
    if (line.isEmpty) continue;
    final item = line.startsWith('- ');
    if (item != inList) body.writeln(item ? '<ul>' : '</ul>');
    inList = item;
    if (item) {
      body.writeln('<li>${line.substring(2)}</li>');
    } else if (line.startsWith('## ')) {
      body.writeln('<h2>${line.substring(3)}</h2>');
    } else if (line.startsWith('# ')) {
      title = line.substring(2);
      body.writeln('<h1>$title</h1>');
    } else if (line.startsWith('&gt; ')) {
      body.writeln('<p class="note">${line.substring(5)}</p>');
    } else {
      body.writeln('<p>$line</p>');
    }
  }
  if (inList) body.writeln('</ul>');
  final links = [
    for (final MapEntry(:key, :value) in _languages.entries)
      key == language ? value : '<a href="${document}_$key.html">$value</a>',
  ].join(' · ');
  return '''
<!DOCTYPE html>
<html lang="$language">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>$title — QO'SHNI</title>
<link rel="icon" type="image/png" href="/favicon.png">
<style>
:root { color-scheme: light dark; }
body { max-width: 680px; margin: 0 auto; padding: 24px 16px 64px; font: 17px/1.6 system-ui, sans-serif; }
h1 { line-height: 1.25; }
h2 { margin-top: 32px; font-size: 1.2em; }
.note { padding: 12px 16px; border-radius: 12px; background: #0f6b4c22; }
</style>
</head>
<body>
<p><a href="/">QO'SHNI</a></p>
<p>$links</p>
$body</body>
</html>
''';
}
