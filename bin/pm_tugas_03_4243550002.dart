import 'dart:io';

import 'package:pm_tugas_03_4243550002/pm_tugas_03_4243550002.dart'
    as kalkulator;

void main() {
  final List<kalkulator.MataKuliah> data = [];

  print('========================================');
  print('       KALKULATOR IP SEMESTER');
  print('========================================');
  print('Masukkan data mata kuliah.');
  print('Kosongkan nama untuk selesai.\n');

  // Input berulang sampai nama mata kuliah kosong.
  while (true) {
    stdout.write('Nama MK : ');
    final nama = stdin.readLineSync()?.trim() ?? '';

    if (nama.isEmpty) {
      break;
    }

    try {
      stdout.write('SKS     : ');
      final inputSks = stdin.readLineSync() ?? '';
      final sks = kalkulator.validasiSks(inputSks);

      stdout.write('Nilai   : ');
      final inputNilai = stdin.readLineSync() ?? '';
      final nilai = kalkulator.validasiNilai(inputNilai);

      data.add(kalkulator.MataKuliah(nama: nama, sks: sks, nilai: nilai));

      print('Data mata kuliah berhasil ditambahkan.\n');
    } on FormatException catch (e) {
      print('Data diabaikan: ${e.message}\n');
    } catch (e) {
      print('Terjadi kesalahan: $e\n');
    }
  }

  if (data.isEmpty) {
    print('\nBelum ada data mata kuliah yang dimasukkan.');
    return;
  }

  // Menampilkan KHS dari nilai tertinggi.
  kalkulator.cetakKhs(data, urutkan: true);
}
