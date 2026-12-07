# Tugas Rutin 3 Pemrograman Mobile: Kalkulator IP Semester.

## Identitas 

| Keterangan | Identitas |
|---|---|
| Nama | Muhammad Rois Lukman Damanik |
| NIM | 4243550002 |
| Kelas | PSIK 24 C |
| Program Studi | Ilmu Komputer |
| Mata Kuliah | Pemrograman Mobile |

## Screenshot Pengujian

### 1. Pengujian Input Tidak Valid

![Pengujian Input Tidak Valid](screenshot/pengujian_input_salah.png)

### 2. Hasil Kartu Hasil Studi

![Hasil Kartu Hasil Studi](screenshot/hasil_khs.png)

## Penjelasan Higher-Order Function dan Error Handling

Dalam program ini, metode `fold()` digunakan untuk membantu menghitung total bobot nilai berdasarkan SKS. Metode `where()` digunakan untuk mencari mata kuliah yang perlu diperbaiki, sedangkan `sort()` digunakan untuk mengurutkan data mata kuliah.

Program ini juga menggunakan closure melalui fungsi `buatPenyaringNilaiRendah()` untuk menentukan batas nilai dalam proses penyaringan mata kuliah.

Pada bagian validasi, fungsi `validasiSks()` digunakan untuk memeriksa jumlah SKS yang dimasukkan. Sementara itu, fungsi `bobotNilai()`digunakan untuk memeriksa nilai huruf dan mengubahnya menjadi bobot angka.

Jika pengguna memasukkan data yang tidak sesuai, program akan memberikan pesan kesalahan dan mengabaikan data tersebut. Dengan adanya validasi dan error handling, program dapat melanjutkan proses tanpa harus berhenti ketika menerima input yang salah.

## Pernyataan Penggunaan AI

Saya menggunakan ChatGPT ketika menemukan bagian kode yang belum saya pahami dan saat program mengalami error. Dan saya memanfaatkan bantuan tersebut untuk mencari tahu penyebab masalah dan memahami cara mengatasinya. Setelah itu, saya mencoba kembali kode di VS Code, menjalankan program, dan memeriksa hasilnya sampai program dapat berjalan dengan baik. 