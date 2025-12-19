= Arsitektur Backend

Dikerjakan oleh Backend Architect.

== Struktur Database (PostgreSQL)
Aplikasi Vendor A menggunakan database PostgreSQL yang di-host secara online
menggunakan Neon. Struktur database dirancang secara relasional untuk
menyimpan dan mengelola data produk secara terorganisir.

Database Vendor A menggunakan satu schema utama yaitu `vendor_a` dengan tabel
utama `warung` yang menyimpan data produk. Setiap record mewakili satu produk
yang dapat diakses melalui API.

Kolom utama pada tabel meliputi:
- `id` sebagai primary key
- `nama_produk`
- `harga`
- `stok` atau keterangan ketersediaan

// Masukkan screenshot struktur tabel dari database PostgreSQL (Neon) di sini

== Data Seeding
Proses data seeding dilakukan dengan memasukkan data produk awal ke dalam
database PostgreSQL. Data dummy digunakan untuk memastikan API dapat diuji
dan menampilkan data secara konsisten.

Vendor A melakukan seeding minimal 10 data produk ke dalam tabel `vendor_a.warung`
menggunakan perintah SQL `INSERT`, sehingga endpoint API dapat langsung
mengembalikan data saat diakses.

// Masukkan screenshot hasil data seeding (SELECT * FROM vendor_a.warung) di sini
