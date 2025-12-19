# Vendor B
Vendor B API adalah REST API sederhana berbasis Node.js dan Express yang terhubung ke database PostgreSQL (Neon). Project ini menyediakan endpoint untuk mengambil data item vendor dari database dan mengembalikannya dalam format JSON. API ini cocok digunakan sebagai backend service sederhana untuk aplikasi frontend, microservice, atau keperluan integrasi data.

# Endpoint API
GET /api/data
Mengambil seluruh data dari tabel vendor_b.items dan mengurutkannya berdasarkan sku secara ascending.

# Cara menjalankan project
Pastikan Node.js sudah terinstal
Install depedency: npm install
jalankan server: node server.js
Buka browser atau postman:
http://localhost:3000/api/data


# Pengujian 
Pengujian dilakukan menggunakan postman dengan metode GET pada endpoint '/api/data'. File postman collection telah diexposrt dan disertakan dalam repostrory ini.

# Teknologi yang dipakai
- Node.js
- Exspress.js
- REST API
- Postman
- Github
- Vercel
- neon.tech