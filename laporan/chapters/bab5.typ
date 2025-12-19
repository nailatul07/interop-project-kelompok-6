= State Management & Logic

Dikerjakan oleh Transaction Logic Specialist.

== Pengelolaan State Data
Pada aplikasi Vendor A, pengelolaan state tidak dilakukan pada sisi antarmuka,
melainkan pada sisi backend melalui pengolahan data hasil query database.

State data direpresentasikan dalam bentuk hasil query PostgreSQL yang diambil
secara real-time setiap kali endpoint API diakses. Dengan pendekatan ini,
data yang ditampilkan selalu mencerminkan kondisi terbaru di database.

== Logika Pengolahan Data
Logika pengolahan data diterapkan pada server sebelum data dikirimkan ke client.
Server bertanggung jawab untuk menentukan data apa saja yang dikirimkan
berdasarkan aturan bisnis yang telah ditentukan.

Contoh logika yang diterapkan meliputi:
- Pengurutan data produk berdasarkan ID
- Pembatasan jumlah data yang dikirimkan
- Penyesuaian response sesuai kondisi data

Pendekatan ini memastikan bahwa logika utama sistem berada di backend,
sehingga client hanya berperan sebagai penerima data.
