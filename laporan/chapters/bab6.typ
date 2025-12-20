= BAB VI
= Integrasi & Git Branching

Dikerjakan oleh Integrator sebagai penanggung jawab penggabungan kode dan sinkronisasi repository.

== Strategi Branching

Strategi branching pada project interoperabilitas ini mengikuti instruksi yang telah ditentukan, di mana setiap peran memiliki branch masing-masing. Integrator menggunakan branch khusus untuk mengembangkan dan mengelola service integrasi data.

Branch yang digunakan pada sisi integrator adalah:

- `integrator` → branch utama untuk service integrasi data
- `main` → branch default repository

Pengembangan dilakukan langsung pada branch `integrator` agar tidak mengganggu branch lain yang digunakan oleh vendor

== Proses Integrasi Kode

Setiap perubahan kode pada integrator dilakukan melalui proses commit berkala untuk mencatat perkembangan pengerjaan. Commit dilakukan setelah penambahan fitur utama seperti pengambilan data vendor, penerapan logika diskon, dan penggabung an output data.

Branch `integrator` kemudian di-*push* ke repository GitHub agar dapat diakses oleh anggota tim lain dan dosen pengampu.

== Dokumentasi dan Pengujian

Sebagai bagian dari proses integrasi, integrator juga menyiapkan dokumentasi berupa file README dan Postman Collection untuk memudahkan proses pengujian endpoint `/api/integrate`.

Pengujian dilakukan secara manual menggunakan Postman untuk memastikan endpoint berjalan dengan baik dan data dari seluruh vendor berhasil digabungkan.

// Git Graph branch integrator 
#image("../images/git_graph_integrator..png", width: 100%)