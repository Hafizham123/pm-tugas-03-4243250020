# Tugas Rutin 3 - Kalkulator IP Semester (Console)

## (a) Identitas Mahasiswa
* **Nama:** Hafizham Mufti Siregar
* **NIM:** 4243250020
* **Kelas:** PSIK 24D
* **Mata Kuliah:** Pemrograman Mobile

---

## (b) Tangkapan Layar Pengujian Program
*Sesi pengujian mencakup input mata kuliah yang valid serta minimal satu input yang salah (misalnya SKS di luar rentang 1–6 atau nilai huruf di luar A–E).*

<img width="680" height="385" alt="Screenshot 2026-12-08 214538" src="https://github.com/user-attachments/assets/2765c983-c707-4341-a8bc-c7fb1ec96363" />


---

## (c) Penjelasan Konsep Higher-Order Function dan Error Handling

Pada program ini, higher-order function diterapkan di beberapa fungsi untuk mengolah daftar mata kuliah secara ringkas. Di dalam fungsi `hitungIp()`, method `.fold()` digunakan untuk mengakumulasi total SKS dan total nilai mutu dari seluruh elemen `List`. di dalam fungsi `cetakKhs()`, method `.sort()` dengan fungsi pembanding `(a, b) => b.bobot.compareTo(a.bobot)` dipakai untuk mengurutkan mata kuliah dari nilai tertinggi ke terendah, sedangkan `.where()` dan `.map()` digunakan untuk menyaring daftar mata kuliah dengan bobot di bawah 2.0.

Untuk mekanisme error handling, program memanfaatkan fungsi validasi `validasiSks()` dan `konversiBobot()` yang secara eksplisit melemparkan `FormatException` menggunakan `throw` apabila input SKS bukan angka 1–6 atau nilai huruf tidak valid. Pengecualian tersebut kemudian ditangkap di dalam blok `try-on FormatException-catch` pada fungsi `main()`, sehingga data yang keliru dapat diabaikan dengan pesan peringatan tanpa menghentikan jalannya program.

---

## (d) Pernyataan Penggunaan AI
Dalam pengerjaan tugas ini, saya menggunakan bantuan asisten AI (Gemini) untuk memverifikasi kesesuaian kode dengan seluruh spesifikasi modul dan membantu menyusun logika *higher-order function* (`fold`, `where`, `sort`) serta *exception handling*. Seluruh kode program telah diuji coba secara mandiri di perangkat lokal dan dipahami cara kerjanya.
