const { loginSchema } = require("./auth.validation");
const { loginUser } = require("./auth.service");

async function login(req, res) {
  try {
    const validatedData = loginSchema.parse(req.body);

    const result = await loginUser(validatedData);

    return res.status(200).json({
      success: true,
      message: "Inicio de sesión exitoso",
      data: result,
    });
  } catch (error) {
    if (error.name === "ZodError") {
      return res.status(400).json({
        success: false,
        message: "Datos de entrada inválidos",
        errors: error.issues,
      });
    }

    if (
      error.message === "Credenciales inválidas" ||
      error.message === "El usuario está inactivo"
    ) {
      return res.status(401).json({
        success: false,
        message: error.message,
      });
    }

    return res.status(500).json({
      success: false,
      message: "Error interno del servidor",
      error: error.message,
    });
  }
}

module.exports = {
  login,
};