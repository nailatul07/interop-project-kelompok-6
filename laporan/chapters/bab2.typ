= BAB II
= Bukti Keaslian Kode (Strict Mode)

Bab ini bertujuan untuk menunjukkan bahwa kode integrator dibuat secara mandiri oleh penulis dan bukan hasil penggunaan *Code generator* otomatis. Seluruh logika ditulis menyesuaikan kebutuhan integrator antar vendor.

== Watermark Code
Berikut adalah bukti keasilian pada service integrator yang ditunjukkan melalui struktur logika dan penulisan kode secara manual.

#align(center)[
#image("../images/Potongan_kode.png", width: 80%)
]

*Penjelasan:* Kode integrator ditulis menggunakan Express.js dengan endpoint `/api/integrate`. Pada kode tersebut terlihat proses pengambilan data dari Vendor A, Vendor B, dan Vendor C menggunakan `fetch`( Diikuti dengan link vercel Vendor masing - masing ), kemudian dilakukan pengolahan data satu persatu sebelum digabungkan ke dalam satu output.

== Logic Trap ( Aturan integrasi data )
Untuk memastikan kode tidak bersifat umum, integrator menrapkan aturan logika khusus sesuai dengan intruksi interoperabilitas atau sesuai tugas dari dosen.

```js
// Diskon khusus Vendor A
const hargaAsli = parseInt(item.hrg, 10);
      const hargaDiskon = Math.round(hargaAsli * 0.9);
```
*Penjelasan* : Potongan kode diatas menunjukkan penerapan diskon otomatis sebesar 10% untuk data yang berasal dari Vendor A. Harga awal dikonversi terlebih dahulu ke tipe integer, kemudian dihitung ulang agar menghasilkan nilai harga_final yang valid 

```js
// Label khusus vendor c kategori food
if (item.details.category === "Food") {
        nama += " (Recommended)";
      }
```
*Penjelasan* : Kode tersebut digunakan untuk menambahkan label ( Recommended ) pada produk Vendor C yang memiliki kategori Food. Logika ini bersifat spesifiks dan hanya diterapkan pada integrator.

```js
 const hargaFinal = item.pricing.base_price + item.pricing.tax;
```
*Penjelasan* : Harga akhir pada Vendor C dihitung dengan menumlahkan harga dasar dan pajak. Hasil perhitungan dipastikan bertipe integer agar konsisten dengan aturan type safety pada sistem integrator.  

Dengan adanya logika khusus tersebut, dapat disimpulkan bahwa kode integrator dituis secara mandiri dan memiliki karakteristik yang berbeda beda dari kode generik atau hasil generik otomatis.
