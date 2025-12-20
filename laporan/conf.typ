// ===============================
// KONFIGURASI DOKUMEN LAPORAN
// ===============================

// Ukuran kertas & margin (standar laporan kampus)
#set page(
  paper: "a4",
  margin: (
    top: 3cm,
    bottom: 3cm,
    left: 3cm,
    right: 3cm
  )
)

// Font & ukuran teks
#set text(
  font: "Times New Roman",
  size: 12pt,
)

// Penomoran heading (BAB I, 1.1, dst)
#set heading(
  numbering: "1.",
  outlined: true
)

// Jarak antar paragraf
#set par(
  leading: 1.5em,
  spacing: 1em
)

// Penomoran halaman
#set page(
  footer: align(center)[
    page.number()
  ]
)
