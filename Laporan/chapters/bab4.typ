BAB 4 : Implementasi Antarmuka & Auth

= Implementasi Antarmuka & Auth

Dikerjakan oleh UI Engineer dan Auth Controller[cite: 28, 33].

== Halaman Login & Register Halaman login dan register pada aplikasi BANYUWANGI MARKETPLACE dirancang untuk memastikan keamanan dan validitas data pengguna. Validasi form diterapkan dengan ketentuan bahwa password harus memiliki minimal 6 karakter, serta alamat email yang digunakan wajib menggunakan domain resmi kampus sesuai ketentuan ujian[cite: 36].

== Navigasi Sistem navigasi antar halaman diimplementasikan menggunakan metode Navigator.pushReplacement. Pendekatan ini digunakan agar halaman sebelumnya tidak tersimpan di stack navigasi, sehingga pengguna tidak dapat kembali ke halaman login setelah berhasil melakukan autentikasi[cite: 34].