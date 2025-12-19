= Bukti Keaslian Kode (Strict Mode)

Sesuai instruksi ujian untuk mencegah penggunaan *code generator* otomatis
dan memastikan bahwa kode dibuat secara mandiri oleh masing-masing vendor.

== Watermark Code
Berikut adalah bukti penerapan watermark pada kode sumber dengan menggunakan
suffix identitas vendor dan peran pengembang.

Pada aplikasi Vendor A, penamaan variabel, fungsi, dan endpoint disesuaikan
dengan identitas vendor untuk menunjukkan keaslian kode yang dibuat.

*Penjelasan:*  
Contoh penggunaan penamaan seperti `getDataVendorA()` dan `queryVendorA`
menunjukkan bahwa kode dikembangkan khusus oleh Vendor A dan bukan hasil
penyalinan dari vendor lain.

== Logic Trap (Aturan Bisnis Vendor A)
Vendor A menerapkan *logic trap* berupa aturan bisnis sederhana pada pengolahan
data sebagai bentuk pembuktian pemahaman logika program.

Aturan logika yang diterapkan adalah:
jika jumlah data produk bernilai ganjil, maka sistem menampilkan seluruh data,
sedangkan jika bernilai genap, sistem hanya menampilkan sebagian data.

js
// Contoh snippet kode (Logic Trap Vendor A)
function logicTrapVendorA(data) {
  if (data.length % 2 !== 0) {
    return data; // jumlah data ganjil
  } else {
    return data.slice(0, 5); // jumlah data genap
  }
}
