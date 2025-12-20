= BAB IV
= Implementasi Antarmuka & Akses data ( integrator )

Dikerjakan oleh integrator sebagai penyedia layanan API yang diakses oleh client atau sistem lain.

== Endpoint Integrasi Data

Pada sistem integrator, tidak terdapat antar muka pengguna (UI) berupa halaman login atau register. Interaksi dilakukan melalui endpoint REST API yang dapat diakases menggunakan browser atau tools seperti postman.

Endpoint utama yang disediakan adalah 

- `/api/integrate`

Endpoint ini berfungsi untuk menggabungkan data dari Vendor A, Vendor B, dan Vendor C, kemudian mengembalikan data dalam satu format JSON.

== Validasi dan Pengelolahan Data
Meskipun tidak menggunakan autentikasi pengguna, integrator tetap menerapkan validasi data pada sisi backend, khususnya pada pengelolahan harga dan kategori produk.

beberapa validasi yang diterapkan anatar lain : 
- konversi harga dari string ke integer
- Penerapan diskon khusus vendor A
- Penambahan label *( Recommended )* untuk produk vendor C kategori Food.

== Akses dan Pengujian Endpoint

Endpoint `/api/integrate` dapat diakases melalui HTTP GET tanpa autentikasi. Pengujian dilakukan menggunakan postman untuk memastikan data berhasil diterima dan diolah dengan benar sebelum dikirim ke client.

Pendekatan ini dipilih karena integrator berperan sebagai layanan penghubung antar sistem, bukan sebagai aplikasi dengan autentikasi pengguna



  

