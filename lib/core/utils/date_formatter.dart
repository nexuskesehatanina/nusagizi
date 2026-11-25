/// Utility untuk memformat tanggal ISO-8601 ke format tampilan berbahasa
/// Indonesia. Dipakai lintas fitur, sehingga diletakkan di `core/utils`.
class AppDateFormatter {
  const AppDateFormatter._();

  static const List<String> _indonesianMonths = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];

  /// Memformat string tanggal (ISO-8601 seperti `2024-05-12T00:00:00Z`, `YYYY-MM-DD`, atau `DD-MM-YYYY`)
  /// menjadi tampilan berbahasa Indonesia (mis. `12 Mei 2024`).
  ///
  /// Mengonversi ke waktu lokal user ([toLocal]) jika string memiliki informasi timezone/UTC.
  /// Mengembalikan [dateString] apa adanya jika gagal di-parse.
  static String formatIndonesian(String dateString) {
    try {
      // 1. Coba parse sebagai DateTime ISO-8601 (mendukung timestamp UTC dengan 'Z' atau offset)
      final parsed = DateTime.tryParse(dateString);
      if (parsed != null) {
        final localDate = parsed.toLocal();
        return '${localDate.day} ${monthAbbreviation(localDate.month)} ${localDate.year}';
      }

      // 2. Jika bukan format ISO standard (misal DD-MM-YYYY seperti "25-08-2026")
      if (dateString.contains('-')) {
        final parts = dateString.split('T').first.split('-');
        if (parts.length == 3) {
          if (parts[0].length == 4) {
            // YYYY-MM-DD
            final day = int.parse(parts[2]);
            final month = monthAbbreviation(int.parse(parts[1]));
            return '$day $month ${parts[0]}';
          } else {
            // DD-MM-YYYY
            final day = int.parse(parts[0]);
            final month = monthAbbreviation(int.parse(parts[1]));
            return '$day $month ${parts[2]}';
          }
        }
      }

      return dateString;
    } catch (_) {
      return dateString;
    }
  }

  /// Mengembalikan singkatan bulan berbahasa Indonesia untuk [month] (1-12).
  static String monthAbbreviation(int month) => _indonesianMonths[month - 1];

  /// Mem-parsing string berformat ISO-8601, "DD-MM-YYYY", atau "YYYY-MM-DD" menjadi [DateTime].
  /// Selalu mengonversi ke waktu lokal [toLocal].
  /// Mengembalikan [DateTime.now()] jika gagal diurai.
  static DateTime parseDate(String? raw) {
    if (raw == null || raw.isEmpty) return DateTime.now();

    // Coba parse ISO-8601 terlebih dahulu
    final parsedIso = DateTime.tryParse(raw);
    if (parsedIso != null) {
      return parsedIso.toLocal();
    }

    if (!raw.contains('-')) return DateTime.now();

    final parts = raw.split('-');
    if (parts.length != 3) return DateTime.now();

    // Jika bagian pertama 4 digit, asumsikan YYYY-MM-DD
    if (parts[0].length == 4) {
      final year = int.tryParse(parts[0]) ?? DateTime.now().year;
      final month = int.tryParse(parts[1]) ?? 1;
      final day = int.tryParse(parts[2]) ?? 1;
      return DateTime(year, month, day);
    }

    // Selebihnya asumsikan DD-MM-YYYY
    return DateTime(
      int.tryParse(parts[2]) ?? DateTime.now().year,
      int.tryParse(parts[1]) ?? 1,
      int.tryParse(parts[0]) ?? 1,
    );
  }

  /// Menghitung usia (contoh: "2 Tahun 3 Bulan" atau "5 Bulan")
  static String calculateAge(DateTime bdate) {
    final now = DateTime.now();
    int years = now.year - bdate.year;
    int months = now.month - bdate.month;
    if (now.day < bdate.day) months--;
    if (months < 0) {
      years--;
      months += 12;
    }
    return years > 0 ? '$years Tahun $months Bulan' : '$months Bulan';
  }
}
