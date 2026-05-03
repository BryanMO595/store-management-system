<template>
  <main class="min-h-screen bg-slate-950 flex items-center justify-center px-6">
    <section class="w-full max-w-6xl grid grid-cols-1 lg:grid-cols-2 bg-slate-900 rounded-3xl overflow-hidden shadow-2xl border border-slate-800">
      <div class="hidden lg:flex flex-col justify-between p-10 bg-gradient-to-br from-emerald-500 via-teal-600 to-slate-900">
        <div>
          <p class="text-sm font-semibold text-emerald-50 uppercase tracking-widest">Store Management System</p>
          <h1 class="mt-6 text-5xl font-bold text-white leading-tight">
            Control inteligente para una tienda más organizada.
          </h1>
          <p class="mt-6 text-emerald-50 text-lg leading-relaxed">
            Administra ventas, inventario, proveedores, compras, gastos y reportes desde una plataforma moderna y escalable.
          </p>
        </div>

        <div class="grid grid-cols-3 gap-4">
          <div class="bg-white/15 backdrop-blur rounded-2xl p-4">
            <p class="text-3xl font-bold text-white">+120</p>
            <p class="text-sm text-emerald-50">productos</p>
          </div>
          <div class="bg-white/15 backdrop-blur rounded-2xl p-4">
            <p class="text-3xl font-bold text-white">$18k</p>
            <p class="text-sm text-emerald-50">ventas mes</p>
          </div>
          <div class="bg-white/15 backdrop-blur rounded-2xl p-4">
            <p class="text-3xl font-bold text-white">8</p>
            <p class="text-sm text-emerald-50">alertas stock</p>
          </div>
        </div>
      </div>

      <div class="p-8 sm:p-12">
        <div class="mb-10">
          <div class="w-14 h-14 rounded-2xl bg-emerald-500 flex items-center justify-center text-white text-2xl font-bold">
            S
          </div>
          <h2 class="mt-6 text-3xl font-bold text-white">Iniciar sesión</h2>
          <p class="mt-2 text-slate-400">Accede al panel administrativo de la tienda.</p>
        </div>

        <form class="space-y-5" @submit.prevent="goToDashboard">
          <div>
            <label class="block text-sm font-medium text-slate-300 mb-2">Usuario o correo</label>
            <input
              v-model="identifier"
              type="text"
              class="w-full rounded-2xl bg-slate-800 border border-slate-700 px-4 py-3 text-white outline-none focus:ring-2 focus:ring-emerald-500"
              placeholder="bryanadmin"
            />
          </div>

          <div>
            <label class="block text-sm font-medium text-slate-300 mb-2">Contraseña</label>
            <input
              v-model="password"
              type="password"
              class="w-full rounded-2xl bg-slate-800 border border-slate-700 px-4 py-3 text-white outline-none focus:ring-2 focus:ring-emerald-500"
              placeholder="••••••••"
            />
          </div>

          <button
            type="submit"
            class="w-full rounded-2xl bg-emerald-500 hover:bg-emerald-400 text-slate-950 font-bold py-3 transition"
          >
            Entrar al sistema
          </button>
        </form>

        <p class="mt-8 text-sm text-slate-500">
          Proyecto académico-profesional desarrollado con Vue, Node.js y PostgreSQL.
        </p>
      </div>
    </section>
  </main>
</template>

<script setup>
import { ref } from "vue";
import { useRouter } from "vue-router";

const router = useRouter();

const identifier = ref("bryanadmin");
const password = ref("Admin123*");

function goToDashboard() {
  router.push("/app/dashboard");
}
</script>