/// İki metin arasındaki değişen satırlar (en uzun ortak alt dizi ile).
class LineDiff {
  const LineDiff({required this.removed, required this.added});

  /// Eski metinde silinen/değişen satırlar (1 tabanlı).
  final Set<int> removed;

  /// Yeni metinde eklenen/değişen satırlar (1 tabanlı).
  final Set<int> added;

  int get changedCount =>
      added.length > removed.length ? added.length : removed.length;

  static LineDiff compute(String before, String after) {
    final a = _lines(before);
    final b = _lines(after);
    final n = a.length;
    final m = b.length;
    // lcs[i][j] = a[i..] ile b[j..] arasındaki LCS uzunluğu.
    final lcs = List.generate(n + 1, (_) => List<int>.filled(m + 1, 0));
    for (var i = n - 1; i >= 0; i--) {
      for (var j = m - 1; j >= 0; j--) {
        lcs[i][j] = a[i] == b[j]
            ? lcs[i + 1][j + 1] + 1
            : (lcs[i + 1][j] >= lcs[i][j + 1] ? lcs[i + 1][j] : lcs[i][j + 1]);
      }
    }
    final removed = <int>{};
    final added = <int>{};
    var i = 0;
    var j = 0;
    while (i < n && j < m) {
      if (a[i] == b[j]) {
        i++;
        j++;
      } else if (lcs[i + 1][j] >= lcs[i][j + 1]) {
        removed.add(++i);
      } else {
        added.add(++j);
      }
    }
    while (i < n) {
      removed.add(++i);
    }
    while (j < m) {
      added.add(++j);
    }
    return LineDiff(removed: removed, added: added);
  }

  static List<String> _lines(String text) {
    final t = text.endsWith('\n') ? text.substring(0, text.length - 1) : text;
    return t.split('\n');
  }
}
