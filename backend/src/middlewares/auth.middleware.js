const jwt = require("jsonwebtoken");

function authenticateToken(req, res, next) {
  try {
    const authHeader = req.headers.authorization;

    // 1. Verificar que venga el header
    if (!authHeader) {
      return res.status(401).json({
        success: false,
        message: "Token no proporcionado",
      });
    }

    // 2. Separar "Bearer token"
    const parts = authHeader.split(" ");

    if (parts.length !== 2) {
      return res.status(401).json({
        success: false,
        message: "Formato de token inválido",
      });
    }

    const scheme = parts[0];
    const token = parts[1];

    // 3. Validar esquema Bearer
    if (scheme !== "Bearer") {
      return res.status(401).json({
        success: false,
        message: "Formato de token inválido",
      });
    }

    // 4. Verificar token
    const decoded = jwt.verify(token, process.env.JWT_SECRET);

    // 5. Guardar usuario en request
    req.user = decoded;

    next();
  } catch (error) {
    return res.status(401).json({
      success: false,
      message: "Token inválido o expirado",
      error: error.message,
    });
  }
}

module.exports = {
  authenticateToken,
};