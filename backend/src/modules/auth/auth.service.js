const bcrypt = require("bcrypt");
const jwt = require("jsonwebtoken");
const { findUserByUsernameOrEmail } = require("./auth.repository");

async function loginUser({ identifier, password }) {
  const user = await findUserByUsernameOrEmail(identifier);

  if (!user) {
    throw new Error("Credenciales inválidas");
  }

  if (!user.activo) {
    throw new Error("El usuario está inactivo");
  }

  const passwordMatches = await bcrypt.compare(password, user.password_hash);

  if (!passwordMatches) {
    throw new Error("Credenciales inválidas");
  }

  const tokenPayload = {
    id_usuario: user.id_usuario,
    id_rol: user.id_rol,
    username: user.username,
    email: user.email,
    rol: user.rol_nombre,
  };

  const token = jwt.sign(tokenPayload, process.env.JWT_SECRET, {
    expiresIn: "8h",
  });

  return {
    user: {
      id_usuario: user.id_usuario,
      id_rol: user.id_rol,
      nombre_completo: user.nombre_completo,
      username: user.username,
      email: user.email,
      rol: user.rol_nombre,
    },
    token,
  };
}

module.exports = {
  loginUser,
};