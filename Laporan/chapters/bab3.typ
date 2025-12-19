
BAB 3 : Arsitektur Backend

= Arsitektur Backend

Dikerjakan oleh Backend Architect[cite: 23].

== Struktur Database (Firestore) Struktur database pada sistem BANYUWANGI MARKETPLACE menggunakan Firestore dengan tiga collection utama, yaitu Users, Products, dan Transactions[cite: 13, 15, 17].

Collection Users digunakan untuk menyimpan data pengguna aplikasi, collection Products menyimpan data produk dari masing-masing vendor, sedangkan collection Transactions digunakan untuk mencatat aktivitas transaksi yang dilakukan oleh pengguna.

// Masukkan Screenshot Firebase Console di sini

== Data Seeding Tahap data seeding dilakukan dengan memasukkan minimal 10 produk dummy ke dalam database Firebase sebagai data awal. Proses ini bertujuan untuk memastikan struktur database berjalan dengan baik serta dapat digunakan untuk kebutuhan pengujian aplikasi[cite: 27].