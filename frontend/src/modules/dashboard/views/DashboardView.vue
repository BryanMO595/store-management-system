<template>
  <section class="space-y-6">
    <div class="grid grid-cols-1 sm:grid-cols-2 xl:grid-cols-4 gap-5">
      <article
        v-for="card in cards"
        :key="card.title"
        class="bg-white rounded-3xl p-6 shadow-sm border border-slate-200"
      >
        <div class="flex items-start justify-between">
          <div>
            <p class="text-sm text-slate-500">{{ card.title }}</p>
            <h3 class="mt-3 text-3xl font-bold text-slate-900">{{ card.value }}</h3>
            <p class="mt-2 text-sm text-emerald-600 font-medium">{{ card.trend }}</p>
          </div>
          <div class="w-12 h-12 rounded-2xl bg-slate-100 flex items-center justify-center text-2xl">
            {{ card.icon }}
          </div>
        </div>
      </article>
    </div>

    <div class="grid grid-cols-1 xl:grid-cols-3 gap-6">
      <article class="xl:col-span-2 bg-white rounded-3xl p-6 shadow-sm border border-slate-200">
        <div class="flex items-center justify-between mb-6">
          <div>
            <h3 class="text-xl font-bold text-slate-900">Resumen de ventas</h3>
            <p class="text-sm text-slate-500">Comportamiento semanal simulado</p>
          </div>
          <span class="px-3 py-1 rounded-full bg-emerald-100 text-emerald-700 text-sm font-semibold">
            Esta semana
          </span>
        </div>

        <div class="h-72 flex items-end gap-4">
          <div
            v-for="bar in bars"
            :key="bar.day"
            class="flex-1 flex flex-col items-center gap-3"
          >
            <div
              class="w-full rounded-t-2xl bg-emerald-500"
              :style="{ height: bar.height + '%' }"
            ></div>
            <p class="text-xs text-slate-500">{{ bar.day }}</p>
          </div>
        </div>
      </article>

      <article class="bg-white rounded-3xl p-6 shadow-sm border border-slate-200">
        <h3 class="text-xl font-bold text-slate-900">Stock bajo</h3>
        <p class="text-sm text-slate-500 mb-5">Productos que requieren atención</p>

        <div class="space-y-4">
          <div
            v-for="product in lowStock"
            :key="product.name"
            class="flex items-center justify-between p-4 rounded-2xl bg-slate-50"
          >
            <div>
              <p class="font-semibold text-slate-800">{{ product.name }}</p>
              <p class="text-sm text-slate-500">Mínimo: {{ product.min }}</p>
            </div>
            <span class="px-3 py-1 rounded-full bg-red-100 text-red-600 text-sm font-bold">
              {{ product.stock }}
            </span>
          </div>
        </div>
      </article>
    </div>

    <div class="grid grid-cols-1 xl:grid-cols-2 gap-6">
      <article class="bg-white rounded-3xl p-6 shadow-sm border border-slate-200">
        <h3 class="text-xl font-bold text-slate-900 mb-5">Últimas ventas</h3>

        <div class="overflow-x-auto">
          <table class="w-full text-left">
            <thead>
              <tr class="text-sm text-slate-500 border-b">
                <th class="pb-3">Folio</th>
                <th class="pb-3">Método</th>
                <th class="pb-3">Total</th>
                <th class="pb-3">Estado</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="sale in recentSales" :key="sale.id" class="border-b last:border-0">
                <td class="py-4 font-medium text-slate-800">#{{ sale.id }}</td>
                <td class="py-4 text-slate-600">{{ sale.method }}</td>
                <td class="py-4 font-bold text-slate-900">${{ sale.total }}</td>
                <td class="py-4">
                  <span class="px-3 py-1 rounded-full bg-emerald-100 text-emerald-700 text-xs font-bold">
                    {{ sale.status }}
                  </span>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </article>

      <article class="bg-white rounded-3xl p-6 shadow-sm border border-slate-200">
        <h3 class="text-xl font-bold text-slate-900 mb-5">Próximos módulos</h3>

        <div class="space-y-3">
          <div
            v-for="module in modules"
            :key="module"
            class="flex items-center justify-between p-4 rounded-2xl border border-slate-200"
          >
            <span class="font-medium text-slate-700">{{ module }}</span>
            <span class="text-xs font-bold text-slate-500 bg-slate-100 px-3 py-1 rounded-full">
              Planeado
            </span>
          </div>
        </div>
      </article>
    </div>
  </section>
</template>

<script setup>
const cards = [
  { title: "Ventas del día", value: "$1,850", trend: "+12% vs ayer", icon: "🧾" },
  { title: "Gastos del día", value: "$420", trend: "Controlado", icon: "💸" },
  { title: "Productos activos", value: "124", trend: "+6 nuevos", icon: "📦" },
  { title: "Utilidad estimada", value: "$980", trend: "+8% semanal", icon: "📈" },
];

const bars = [
  { day: "Lun", height: 45 },
  { day: "Mar", height: 70 },
  { day: "Mié", height: 55 },
  { day: "Jue", height: 85 },
  { day: "Vie", height: 65 },
  { day: "Sáb", height: 95 },
  { day: "Dom", height: 50 },
];

const lowStock = [
  { name: "Coca-Cola 600ml", stock: 4, min: 10 },
  { name: "Sabritas Original", stock: 3, min: 8 },
  { name: "Leche 1L", stock: 2, min: 6 },
];

const recentSales = [
  { id: "0001", method: "Efectivo", total: "185.00", status: "Registrada" },
  { id: "0002", method: "Transferencia", total: "320.00", status: "Registrada" },
  { id: "0003", method: "Tarjeta", total: "95.00", status: "Registrada" },
];

const modules = [
  "Gestión de productos",
  "Control de inventario",
  "Registro de ventas",
  "Compras a proveedores",
  "Gastos y reportes",
];
</script>