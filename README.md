Vendor A API Service

Deskripsi Project

Project Vendor A API Service adalah layanan backend sederhana berbasis Node.js dan Express yang digunakan untuk menyediakan data produk dari database PostgreSQL.

Database yang digunakan di-host menggunakan Neon PostgreSQL, dan koneksi database dikelola melalui environment variable untuk menjaga keamanan.

Penjelasan File

File `package.json`

```json
{
  "name": "vendor-a",
  "version": "1.0.0",
  "type": "module",
  "dependencies": {
    "dotenv": "^17.2.3",
    "express": "^5.2.1",
    "pg": "^8.16.3"
  }
}
```

Fungsi:

* Menyimpan informasi dasar project Node.js
* Mengatur daftar dependency yang dibutuhkan aplikasi
* Menentukan bahwa project menggunakan ES Module (`type: module`)

Penjelasan Dependency:

* `express` → Framework web untuk membuat server dan API
* `pg` → Library untuk koneksi dan query ke database PostgreSQL
* `dotenv` → Memuat variabel lingkungan dari file `.env`

File ini digunakan oleh `npm` untuk melakukan instalasi dependency melalui perintah `npm install`.

---

 File `.env`

 File `.env`

```env
DATABASE_URL=postgresql://username:password@host/database?sslmode=require
```

Fungsi:

* Menyimpan URL koneksi database PostgreSQL
* Menghindari penulisan kredensial database langsung di kode
* Membantu menjaga keamanan data sensitif

`DATABASE_URL` digunakan oleh aplikasi untuk menghubungkan server dengan database Neon PostgreSQL.



File `db.js`

```javascript
import pkg from "pg";
const { Pool } = pkg;

export const pool = new Pool({
  connectionString: process.env.DATABASE_URL,
  ssl: { rejectUnauthorized: false }
});
```

Fungsi:

* Mengatur koneksi ke database PostgreSQL menggunakan library `pg`
* Membuat **Pool koneksi** agar query database lebih efisien
* Mengambil URL database dari environment variable (`process.env.DATABASE_URL`)

File ini bertindak sebagai **jembatan antara server dan database**.



File `server.js`

```javascript
import dotenv from "dotenv";
dotenv.config();

import express from "express";
import { pool } from "./db.js";

const app = express();

app.get("/api/data", async (req, res) => {
  try {
    const q = "SELECT * FROM vendor_a.warung ORDER BY id ASC";
    const { rows } = await pool.query(q);
    res.json(rows);
  } catch (e) {
    res.status(500).json({ error: e.message });
  }
});

export default app;
```

Fungsi:

* Menginisialisasi server Express
* Memuat konfigurasi environment menggunakan `dotenv`
* Menyediakan endpoint API `GET /api/data`
* Mengambil data dari tabel `vendor_a.warung` di database
* Mengirim data dalam format JSON ke client

Endpoint ini berperan sebagai API Vendor A.

---

Cara Menjalankan Project

Install Dependency

```bash
npm install
```

Konfigurasi Environment

Buat file `.env` dan isi dengan:

```env
DATABASE_URL=postgresql://username:password@host/database?sslmode=require
```

Jalankan Server

```bash
node server.js
```

Server akan aktif dan API dapat diakses melalui:

```
http://localhost:3000/api/data
```

*(Port menyesuaikan konfigurasi server)*

---

Contoh Response API

```json
[
  {
    "id": 1,
    "nama_produk": "Kopi Bubuk",
    "harga": 15000
  }
]
```

---

Catatan Keamanan

* File `.env` tidak boleh di-upload ke GitHub
* Gunakan `.gitignore` untuk mengabaikan `.env`
* Kredensial database disimpan aman melalui environment variable

