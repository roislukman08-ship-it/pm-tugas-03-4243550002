import 'package:test/test.dart';
import 'package:pm_tugas_03_4243550002/pm_tugas_03_4243550002.dart';

void main() {
  group('Pengujian Kalkulator IP Semester', () {
    test('Konversi nilai huruf menjadi bobot angka', () {
      expect(bobotNilai('A'), 4);
      expect(bobotNilai('B'), 3);
      expect(bobotNilai('C'), 2);
      expect(bobotNilai('D'), 1);
      expect(bobotNilai('E'), 0);
    });

    test('Nilai huruf yang salah menghasilkan exception', () {
      expect(() => bobotNilai('F'), throwsFormatException);
    });

    test('Validasi SKS menerima angka 1 sampai 6', () {
      expect(validasiSks('3'), 3);
      expect(() => validasiSks('0'), throwsFormatException);
      expect(() => validasiSks('abc'), throwsFormatException);
    });

    test('Menghitung IP semester dengan benar', () {
      final data = [
        const MataKuliah(nama: 'Pemrograman Mobile', sks: 3, nilai: 'A'),
        const MataKuliah(nama: 'Statistika', sks: 2, nilai: 'B'),
        const MataKuliah(nama: 'Etika Profesi', sks: 2, nilai: 'D'),
      ];

      expect(hitungIp(data), closeTo(2.86, 0.01));
    });

    test('IP kosong menghasilkan 0', () {
      expect(hitungIp([]), 0.0);
    });

    test('Menentukan predikat IP', () {
      expect(predikat(3.75), 'Dengan Pujian');
      expect(predikat(3.25), 'Memuaskan');
      expect(predikat(2.50), 'Cukup');
      expect(predikat(1.50), 'Perlu Ditingkatkan');
    });

    test('Closure menyaring nilai di bawah batas bobot', () {
      final data = [
        const MataKuliah(nama: 'Matematika', sks: 3, nilai: 'A'),
        const MataKuliah(nama: 'Jaringan', sks: 2, nilai: 'D'),
      ];

      final hasil = data.where(buatPenyaringNilaiRendah(2)).toList();

      expect(hasil.length, 1);
      expect(hasil.first.nama, 'Jaringan');
    });
  });
}
