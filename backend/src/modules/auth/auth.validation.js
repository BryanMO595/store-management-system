const { z } = require("zod");

const loginSchema = z.object({
  identifier: z
    .string({
      required_error: "El usuario o correo es obligatorio",
    })
    .min(1, "El usuario o correo es obligatorio"),

  password: z
    .string({
      required_error: "La contraseña es obligatoria",
    })
    .min(1, "La contraseña es obligatoria"),
});

module.exports = {
  loginSchema,
};