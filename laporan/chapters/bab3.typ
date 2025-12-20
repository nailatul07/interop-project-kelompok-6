= BAB III
= Arsitektur Backend

Bab ini membahas arsitektur backend pada integrator yang berfungsi sebagai penghubung antara beberapa vendor dengan format data yang berbeda.

== Struktur Backend integrator

Backend integrator dibangun dengan menggunakan Node.js dengn framework Express.js. integrator tidak memiliki database sendiri, melainkan mengambil data langsung dari masing - masing vendor melalui REST API publik ( Memanggil melalui link vercel ).

Arsitektur integrator bersifat *stateless*, sehingga setiap permintaan ke endpoint akan selalu mengambil data terbaru dari vendor A, Vendor B, dan vendor C.

#align(center)[
#image("../images/struktur_integrator.png", width: 50%)
]

== Sumber Data Vendor

integrator menggunakan tiga sumber data utama yang berasal dari vendor berbeda, yaitu:

- Vendor A : Menyediakan data produk Warung Legacy dengan harga dalam bentuk string.
- Vendor B : Menyediakan data produk Distro Modern dengan struktur harga integer.
- Vendor C : Menyediakan data menu Resto &Kuliner dengan struktur detail dan pricing terpisah.

Setiap vendor memiliki format JSON yang berbeda sehingga memerlukan proses penyesuaian sebelum data dapat digabungkan.

== Proses Pengambilan Data 

Pengambilan data dilakukan menggunakan libary `node-fetch` pada endpoint `/api/integrate`. Setiap vendor diakses melalui link vercel masing - masing, lalu hasilnya diolah sebelum digabungkan ke dalam satu response.

```js 
// Contoh pengambilan data vendor A
const vendorA = await fetch("https://vendor-a-cyan.vercel.app/api/data").then(r => r.json());
```
*Penjelasan* : Potongan kode diatas menunjukkan proses pengambilan data dari Vendor A. Proses yang sama juga diterapkan pada Vendor B dan Vendor C dengan endpoint yang berbeda.

== Integrasi Tanpa database

Integrator tidak melukan penyimpanan data ke dalam database. Semua data diolah secara langsung dimemori dan dikirim kembali ke clien dalam satu response JSON.

Pendekatan ini dipilih agar integrator tetap sederhana dan fokus pada proses interoperabilitas antar sistem, bukan pada pengeloaan data internal.

