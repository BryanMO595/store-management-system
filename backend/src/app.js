const express = require("express");
const cors = require("cors");
const helmet = require("helmet");
const morgan = require("morgan");

const pool = require("./database/db");
const authRoutes = require("./modules/auth/auth.routes");
const { authenticateToken } = require("./middlewares/auth.middleware");

const app = express();

// Middlewares globales
app.use(helmet());
app.use(cors());
app.use(morgan("dev"));
app.use(express.json());

// Ruta raíz
app.get("/", (req, res) => {
  res.status(200).json({
    success: true,
    message: "Store Management System API is running",
  });
});

// Health check
app.get("/api/health", (req, res) => {
  res.status(200).json({
    success: true,
    message: "Backend is running correctly",
  });
});

// Prueba de conexión a PostgreSQL
app.get("/api/test-db", async (req, res) => {
  try {
    const result = await pool.query("SELECT NOW() AS now");

    res.status(200).json({
      success: true,
      message: "Database connection successful",
      data: result.rows[0],
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: "Database connection failed",
      error: error.message,
    });
  }
});

// Rutas del módulo auth
app.use("/api/auth", authRoutes);

// Ruta protegida de prueba
app.get("/api/protected", authenticateToken, (req, res) => {
  res.status(200).json({
    success: true,
    message: "Protected route accessed successfully",
    user: req.user,
  });
});

module.exports = app;