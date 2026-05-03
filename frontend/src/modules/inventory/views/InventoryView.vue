<template>
  <section class="space-y-6">
    <div class="bg-white rounded-3xl p-8 shadow-sm border border-slate-200">
      <p class="text-sm font-semibold text-emerald-600 uppercase tracking-wide">
        Módulo en desarrollo
      </p>

      <h1 class="mt-3 text-3xl font-bold text-slate-900">
        Control de inventario
      </h1>

      <p class="mt-3 text-slate-500 max-w-3xl">
        En esta sección se consultarán las existencias actuales, movimientos de
        inventario, ajustes manuales, entradas por compra, salidas por venta y
        productos con stock bajo.
      </p>

      <div class="mt-8 grid grid-cols-1 md:grid-cols-3 gap-4">
        <div class="rounded-2xl bg-slate-50 border border-slate-200 p-5">
          <p class="font-bold text-slate-900">Existencias</p>
          <p class="text-sm text-slate-500 mt-1">Stock actual por producto.</p>
        </div>

        <div class="rounded-2xl bg-slate-50 border border-slate-200 p-5">
          <p class="font-bold text-slate-900">Movimientos</p>
          <p class="text-sm text-slate-500 mt-1">Entradas, salidas y ajustes.</p>
        </div>

        <div class="rounded-2xl bg-slate-50 border border-slate-200 p-5">
          <p class="font-bold text-slate-900">Stock bajo</p>
          <p class="text-sm text-slate-500 mt-1">Alertas para reabastecimiento.</p>
        </div>
      </div>
    </div>
  </section>
</template>