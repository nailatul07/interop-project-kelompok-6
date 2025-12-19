BAB 5 : State Management & Logic

= State Management & Logic

Dikerjakan oleh Transaction Logic Specialist[cite: 37].

== State Keranjang Pengelolaan state keranjang pada aplikasi BANYUWANGI MARKETPLACE menggunakan salah satu pendekatan state management seperti Provider, Bloc, atau GetX. State ini mengatur fitur Add to Cart dan Remove from Cart agar perubahan data keranjang dapat langsung tercermin pada antarmuka pengguna[cite: 38, 39].

== Perhitungan Checkout Proses checkout menghitung total harga berdasarkan logika diskon NIM yang telah ditentukan sebelumnya. Selain itu, sistem juga melakukan pengurangan stok produk secara otomatis di Firebase melalui mekanisme transaction write untuk menjaga konsistensi data transaksi[cite: 41].