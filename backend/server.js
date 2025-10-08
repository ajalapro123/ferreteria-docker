const express = require("express");
const mysql = require("mysql2");
const cors = require("cors");
const path = require("path");

const app = express();
app.use(cors());
app.use(express.json());

// Servir estáticos desde backend/assets
app.use("/assets", express.static(path.join(__dirname, "assets")));
console.log("🗂  Sirviendo estáticos desde:", path.join(__dirname, "assets"));

// Conexión a la BD (con Docker)
const db = mysql.createConnection({
  host: "127.0.0.1",
  user: "ferreteria_user",
  password: "ferreteria_pass",
  database: "ferreteria",
  port: 3310,
});

db.connect(err => {
  if (err) {
    console.error("❌ Error conectando a MySQL:", err);
    return;
  }
  console.log("✅ Conectado a MySQL");
});

// Healthcheck
app.get("/", (req, res) => {
  res.send("Servidor funcionando 🚀");
});

// Productos
// Productos
// /productos
// Productos
app.get("/productos", (req, res) => {
  const sql = `
    SELECT 
      id,
      nombre,
      precio,
      cantidad,
      imagen,
      CASE 
        WHEN imagen IS NOT NULL AND imagen <> '' 
          THEN CONCAT('http://localhost:3000/assets/img/productos/', imagen)
        ELSE NULL
      END AS imagenUrl
    FROM productos
  `;

  db.query(sql, (err, rows) => {
    if (err) {
      console.error("❌ Error SQL en /productos:", err);
      return res.status(500).send("Error en la consulta: " + err.code + " - " + err.sqlMessage);
    }

    const data = rows.map(p => ({
      id: p.id,
      nombre: p.nombre,
      precio: Number(p.precio),
      cantidad: p.cantidad,
      imagen: p.imagen,       // ej: alicate.jpg
      imagenUrl: p.imagenUrl, // ej: http://localhost:3000/assets/img/productos/alicate.jpg
    }));

    res.json(data);
  });
});


// Login
app.post("/login", (req, res) => {
  const { correo, password } = req.body;
  db.query(
    "SELECT * FROM clientes WHERE correo = ? AND id = ?",
    [correo, password],
    (err, results) => {
      if (err) {
        console.error(err);
        return res.status(500).send("Error en el servidor");
      }
      if (results.length > 0) {
        res.json({ mensaje: "✅ Login exitoso", usuario: results[0] });
      } else {
        res.status(401).json({ mensaje: "❌ Correo o ID incorrectos" });
      }
    }
  );
});

// ⚠️ Endpoint temporal para crear columna 'imagen' y, si existe imagen_url, rellenarla.
app.get("/admin/fix-imagen", (req, res) => {
  // 1) Crear columna 'imagen' si no existe
  const createImagenCol = `
    ALTER TABLE productos ADD COLUMN imagen VARCHAR(255) NULL AFTER cantidad
  `;

  db.query(createImagenCol, (err1) => {
    // Si ya existía, seguimos; si es otro error, paramos
    if (err1 && err1.code !== "ER_DUP_FIELDNAME") {
      return res
        .status(500)
        .send("❌ Error creando 'imagen': " + err1.code + " - " + err1.sqlMessage);
    }

    // 2) ¿Existe 'imagen_url'? Si sí, copiamos su nombre de archivo a 'imagen'
    const checkImagenUrl = `
      SELECT COUNT(*) AS existe 
      FROM INFORMATION_SCHEMA.COLUMNS 
      WHERE TABLE_SCHEMA = DATABASE() 
        AND TABLE_NAME = 'productos' 
        AND COLUMN_NAME = 'imagen_url'
    `;

    db.query(checkImagenUrl, (err2, rows2) => {
      if (err2) {
        return res
          .status(500)
          .send("❌ Error verificando 'imagen_url': " + err2.code + " - " + err2.sqlMessage);
      }

      const existeImagenUrl = rows2[0].existe > 0;
      if (!existeImagenUrl) {
        return res.send("✅ Listo: 'imagen' creada/verificada. No existe 'imagen_url', no hay nada que copiar.");
      }

      // 3) Copiar nombre de archivo desde imagen_url a imagen (solo donde falta)
      const copyFromUrl = `
        UPDATE productos
        SET imagen = SUBSTRING_INDEX(imagen_url, '/', -1)
        WHERE (imagen IS NULL OR imagen = '')
          AND imagen_url IS NOT NULL AND imagen_url <> ''
      `;

      db.query(copyFromUrl, (err3, result) => {
        if (err3) {
          return res
            .status(500)
            .send("❌ Error copiando desde 'imagen_url': " + err3.code + " - " + err3.sqlMessage);
        }

        res.send("✅ Listo: 'imagen' creada/verificada y valores copiados desde 'imagen_url' (si existía). Filas afectadas: " + result.affectedRows);
      });
    });
  });
});


app.listen(3000, () => {
  console.log("🚀 Servidor backend corriendo en http://localhost:3000");
});

