import express from "express";
import fetch from "node-fetch";

const app = express();
const PORT = 3000;

app.get("/api/integrate", async (req, res) => {
  try {
    const vendorA = await fetch("https://vendor-a-cyan.vercel.app/api/data").then(r => r.json());
    const vendorB = await fetch("https://vendor-b-two.vercel.app/api/data").then(r => r.json());
    const vendorC = await fetch("https://vendor-c-zeta.vercel.app/api/data").then(r => r.json());

    let output = [];

    // VENDOR A -> diskon 10%
    
    vendorA.forEach(item => {
      const hargaAsli = parseInt(item.hrg, 10);
      const hargaDiskon = Math.round(hargaAsli * 0.9);

      output.push({
        ...item,
        harga_final: hargaDiskon,
        sumber: "Vendor A"
      });
    });

    // VENDOR B -> harga_final = price
   
    vendorB.forEach(item => {
      output.push({
        ...item,
        harga_final: item.price,
        sumber: "Vendor B"
      });
    });

    // VENDOR C -> add Recommended + hitung total harga
    
    vendorC.forEach(item => {
      let nama = item.details.name;

      if (item.details.category === "Food") {
        nama += " (Recommended)";
      }

      const hargaFinal = item.pricing.base_price + item.pricing.tax;

      output.push({
        ...item,
        details: {
          ...item.details,
          name: nama
        },
        harga_final: hargaFinal,
        sumber: "Vendor C"
      });
    });

    res.json(output);

  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.listen(PORT, () => {
  console.log(`Integrator berjalan di http://localhost:${PORT}/api/integrate`);
});
