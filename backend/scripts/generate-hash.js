const bcrypt = require("bcrypt");

async function main() {
  try {
    const plainPassword = "Admin123*";
    const saltRounds = 10;

    const hash = await bcrypt.hash(plainPassword, saltRounds);

    console.log("Contraseña original:", plainPassword);
    console.log("Hash generado:");
    console.log(hash);
  } catch (error) {
    console.error("Error al generar hash:", error.message);
  }
}

main();