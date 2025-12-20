= BAB 5
= State Management & Logic ( integrator )

Dikerjakan oleh Integrator sebagai pengelola logika penggabungan data antar vendor.

== Pengelolaan Data Integrasi

Pada sistem integrator, tidak terdapat state management seperti Provider, Bloc, atau GetX karena sistem ini tidak memiliki antarmuka pengguna (UI) dan tidak menyimpan data secara persisten.

Pengelolaan data dilakukan secara langsung didalam satu endpoint `/api/integrate`. Data dari masing - masing vendor diproses menggunakan variable lokal sebelum digabungkan ke dalam satu response JSON.

Pendekatan ini dipilih agar sistem tetap ringan dan fokus pada proses interoperabilitas data.

== Logika pengolahan Data 

Logika utama dalam integrator terletak pada proses pengolahan data dari setiap vendor. Beberapa logika yang diterapkan antara lain:

- Diskon otomatis 10% untuk produk dari vendor A.
- penyesuaian tipe data harga agar bertipe integer
- Penambahan label *(Recommended)* pada produk Vendor C kategori Food

```javascript
const hargaAsli = parseInt(item.hrg, 10);
const hargaDiskon = Math.round(hargaAsli * 0.9);
```

*Penjelasan* : Potongan kode di atas menunjukkan proses perhitungan harga akhir pada Vendor A. Logika ini diterapkan langsung saat data diproses sebelum dikirim ke client.

== Konsistensi Data Output

Seluruh data yang telah diproses digabung kan ke dalam satu array output. Field harga_final dipastikan bertipe integer untuk menjaga konsistensi data antar vendor.

Dengan pendekatan ini, integrator mampu menyajikan data yang seragam meskipun sumber data berasal dari sistem yang berbeda.
