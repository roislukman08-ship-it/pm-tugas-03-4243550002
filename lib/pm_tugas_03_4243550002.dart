class MataKuliah {
  final String nama;
  final int sks;
  final String nilai;

  const MataKuliah({
    required this.nama,
    required this.sks,
    required this.nilai,
  });

  int get bobot => bobotNilai(nilai);
}

// Mengubah nilai huruf menjadi bobot angka.
int bobotNilai(String huruf) {
  switch (huruf.toUpperCase().trim()) {
    case 'A':
      return 4;
    case 'B':
      return 3;
    case 'C':
      return 2;
    case 'D':
      return 1;
    case 'E':
      return 0;
    default:
      throw FormatException('Nilai harus berupa A, B, C, D, atau E.');
  }
}

// Memvalidasi SKS dan melempar exception jika tidak valid.
int validasiSks(String input) {
  final sks = int.tryParse(input);

  if (sks == null || sks < 1 || sks > 6) {
    throw FormatException('SKS harus berupa angka 1-6.');
  }

  return sks;
}

// Memvalidasi nilai huruf.
String validasiNilai(String input) {
  final nilai = input.trim().toUpperCase();

  bobotNilai(nilai);

  return nilai;
}

// Menghitung IP menggunakan fold().
double hitungIp(List<MataKuliah> data) {
  final totalSks = data.fold<int>(0, (total, mk) => total + mk.sks);

  if (totalSks == 0) {
    return 0.0;
  }

  final totalMutu = data.fold<double>(
    0.0,
    (total, mk) => total + (mk.sks * mk.bobot),
  );

  return totalMutu / totalSks;
}

// Menentukan predikat IP.
String predikat(double ip) {
  if (ip >= 3.50) {
    return 'Dengan Pujian';
  } else if (ip >= 3.00) {
    return 'Memuaskan';
  } else if (ip >= 2.00) {
    return 'Cukup';
  } else {
    return 'Perlu Ditingkatkan';
  }
}

// Menghasilkan closure yang mengingat batas bobot.
bool Function(MataKuliah) buatPenyaringNilaiRendah(int batasBobot) {
  return (MataKuliah mk) => mk.bobot < batasBobot;
}

// Mencetak Kartu Hasil Studi.
void cetakKhs(List<MataKuliah> data, {bool urutkan = false}) {
  final daftar = List<MataKuliah>.from(data);

  // Mengurutkan nilai tertinggi menggunakan sort().
  if (urutkan) {
    daftar.sort((a, b) {
      final hasilBobot = b.bobot.compareTo(a.bobot);

      if (hasilBobot != 0) {
        return hasilBobot;
      }

      return a.nama.toLowerCase().compareTo(b.nama.toLowerCase());
    });
  }

  print('\n========== KARTU HASIL STUDI ==========');
  print(
    '${'Mata Kuliah'.padRight(27)}'
    '${'SKS'.padRight(6)}'
    'Nilai',
  );
  print('-' * 43);

  for (final mk in daftar) {
    print(
      '${mk.nama.padRight(27)}'
      '${mk.sks.toString().padRight(6)}'
      '${mk.nilai}',
    );
  }

  final totalSks = data.fold<int>(0, (total, mk) => total + mk.sks);

  final ip = hitungIp(data);

  print('-' * 43);
  print('Total SKS : $totalSks');
  print('IP        : ${ip.toStringAsFixed(2)}');
  print('Predikat  : ${predikat(ip)}');

  // Menggunakan where() untuk mencari nilai rendah.
  final perluDiperbaiki = data.where(buatPenyaringNilaiRendah(2)).toList();

  if (perluDiperbaiki.isEmpty) {
    print('Perlu diperbaiki : Tidak ada');
  } else {
    print(
      'Perlu diperbaiki : '
      '${perluDiperbaiki.map((mk) => mk.nama).join(', ')}',
    );
  }

  print('=' * 43);
}
