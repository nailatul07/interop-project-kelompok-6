= BAB VII
= Pengujian & Penutup

== Handling Data

Pada sistem integrator, pengujian difokuskan pada kemampuan endpoint `/api/integrate` dalam menangani berbagai kondisi data yang berasal dari vendor.

Pengujian dilakukan untuk memastikan:
- Endpoint tetap berjalan ketika salah satu vendor tidak mengembalikan data
- Response tetap berupa array JSON meskipun data kosong
- Field `harga_final` selalu bertipe integer
- Logika diskon dan label produk diterapkan dengan benar

Pengujian dilakukan menggunakan Postman dan browser untuk memastikan endpoint tidak menghasilkan error saat dipanggil.

#figure(
  image("../images/PengujianEndpoint.png", width: 50%),
  caption: [Contoh pengujian di postman menggunakan Endpoint]
)

#figure(
  image("../images/PengujianVercel.png", width: 50%),
  caption: [Contoh pengujian di postman menggunakan Vercel]
)

== Link Video Demo

Sebagai bukti implementasi dan pengujian sistem, dibuat video demo yang menampilkan penejelasan kode, proses pemanggilan endpoint integrator serta hasil output penggabungan data dari seluruh vendor.

- *Link Drive kelompok 6 :* https://drive.google.com/drive/folders/1rVdgCufhg-KuAt164cVjNfdy-8jI68Gp?usp=sharing  

== Penutup

Berdasarkan hasil implementasi dan pengujian yang telah dilakukan, dapat disimpulkan bahwa sistem integrator berhasil menggabungkan data dari beberapa vendor dengan format yang berbeda ke dalam satu output yang seragam.

Sistem ini diharapkan dapat menjadi contoh penerapan interoperabilitas antar sistem berbasis REST API secara sederhana dan efektif.