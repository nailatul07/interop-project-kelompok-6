= Integrasi & Git Branching

Dikerjakan oleh QA Lead.

== Strategi Branching
Pengelolaan kode sumber pada proyek Vendor A menggunakan strategi branching
untuk mendukung pengembangan terstruktur dan kolaboratif.

Branch utama (`main`) digunakan sebagai versi stabil aplikasi, sedangkan
branch pengembangan dibuat untuk setiap fitur utama backend.

Struktur branch yang digunakan antara lain:
- `feature/backend-setup` untuk konfigurasi server dan database
- `feature/api-endpoints` untuk pengembangan endpoint API
- `feature/database-query` untuk logika query PostgreSQL
- `feature/testing-docs` untuk dokumentasi dan pengujian

Strategi ini memungkinkan setiap fitur dikembangkan secara terpisah sebelum
digabungkan ke branch utama melalui proses merge.
