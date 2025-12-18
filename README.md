# Integrator Project Interoperabilitas

## Deskripi
integatro berfungsi sebagai penghubung antara beberapa sistem vendor yang memiliki struktur data berbeda, yaitu Vendor A, Vendor B, dan Vendor C. Integrator mengambil data dari masing-masing vendor melalui REST API kemudian mengambil melalui link vercel, menerapkan logika interoperabilitas, lelu menggabungkan hasilnya dalam satu endpoint. Integrator tidak memiliki database sendiri hanya berperan sebagai service penghubung.

## Endpoint 
### GET /api/integate 
Endpoint ini digunakan untuk mengambil hasil data dari seluruh vendor.
Contohnya : http://localhost:3000/api/integrate

## Logika integrasi
integrator menerapkan tiga logika utama sesuai ketentuan tugas 

1. Diskon warung (Vendor A)
jika data berasal dari Vendor A, maka harga produk akan mendapatkan diskon sebesar 10% dan disimpan di field 'harga_final'

2. Label kuliner (Vendor C)
jika data berhasil dari Vendor C dan kategori produk adalah 'Food' maka sistem akan menambahkan label '(Recommended)' dibelakang nama produk.

3. Type safety 
Field 'harga_final' pada output akhir bertipe 'integer', bukan string untuk menjaga konsistensi data antar sistem.

## Format output
Strutur data asli dari masing-masing vendor tetap dipertahankan.
Integrator hanya menambahkan field: 
- harga_final
- sumber 

## Cara menjalankan project
1. Pastikan Node.js sudah terinstal
2. Install depedency: npm install
3. jalankan server: node server.js
4. Buka browser atau postman:
http://localhost:3000/api/integrate

## Pengujian
Pengujian dilakukan menggunakan postman dengan metode GET pada endpoint '/api/integrate'. File postman collection telah diexposrt dan disertakan dalam repostrory ini.

# Deploy (vercel)
jika sudah deploy, integrator dapat diakses melalui:
https://lead-intregator.vercel.app/api/integrate

## Teknologi yang dipakai
- Node.js
- Exspress.js
- REST API
- Postman
- Github
- Vercel
- neon.tech



