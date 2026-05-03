const pool = require("../../database/db");

async function findUserByUsernameOrEmail(identifier) {
  const query = `
    SELECT 
      u.id_usuario,
      u.id_rol,
      u.nombre_completo,
      u.username,
      u.email,
      u.password_hash,
      u.activo,
      r.nombre AS rol_nombre
    FROM usuarios u
    INNER JOIN roles r ON u.id_rol = r.id_rol
    WHERE u.username = $1 OR u.email = $1
    LIMIT 1;
  `;

  const values = [identifier];
  const result = await pool.query(query, values);

  return result.rows[0] || null;
}

module.exports = {
  findUserByUsernameOrEmail,
};