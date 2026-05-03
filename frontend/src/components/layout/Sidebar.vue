<template>
  <aside class="w-72 bg-slate-950 text-white min-h-screen p-5 hidden lg:block">
    <div class="flex items-center gap-3 mb-10">
      <div class="w-12 h-12 rounded-2xl bg-emerald-500 flex items-center justify-center font-bold text-slate-950">
        S
      </div>
      <div>
        <h1 class="font-bold text-lg">Store Manager</h1>
        <p class="text-xs text-slate-400">Sistema de gestión</p>
      </div>
    </div>

    <nav class="space-y-2">
      <RouterLink
        v-for="item in menu"
        :key="item.label"
        :to="item.to"
        class="flex items-center gap-3 px-4 py-3 rounded-2xl text-slate-300 hover:bg-slate-800 hover:text-white transition"
        active-class="bg-emerald-500 text-slate-950 font-bold hover:bg-emerald-500 hover:text-slate-950"
      >
        <span>{{ item.icon }}</span>
        <span>{{ item.label }}</span>
      </RouterLink>
    </nav>

    <div class="mt-10 p-4 rounded-2xl bg-slate-900 border border-slate-800">
      <p class="text-sm font-semibold">Plan MVP</p>
      <p class="text-xs text-slate-400 mt-1">Auth, productos, ventas, gastos y reportes.</p>
    </div>
  </aside>
</template>

<script setup>
const menu = [
  { label: "Dashboard", to: "/app/dashboard", icon: "📊" },
  { label: "Productos", to: "/app/products", icon: "📦" },
  { label: "Inventario", to: "/app/inventory", icon: "🏷️" },
  { label: "Ventas", to: "/app/sales", icon: "🧾" },
  { label: "Compras", to: "/app/purchases", icon: "🛒" },
  { label: "Proveedores", to: "/app/suppliers", icon: "🚚" },
  { label: "Gastos", to: "/app/expenses", icon: "💸" },
  { label: "Reportes", to: "/app/reports", icon: "📈" },
];
</script>