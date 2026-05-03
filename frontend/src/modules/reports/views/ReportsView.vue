<template>
  <section class="space-y-6">
    <div class="bg-white rounded-3xl p-8 shadow-sm border border-slate-200">
      <p class="text-sm font-semibold text-emerald-600 uppercase tracking-wide">
        Módulo en desarrollo
      </p>

      <h1 class="mt-3 text-3xl font-bold text-slate-900">
        Reportes del negocio
      </h1>

      <p class="mt-3 text-slate-500 max-w-3xl">
        En esta sección se visualizarán reportes de ventas, gastos, compras,
        inventario, productos más vendidos y balance general del negocio.
      </p>

      <div class="mt-8 grid grid-cols-1 md:grid-cols-3 gap-4">
        <div class="rounded-2xl bg-slate-50 border border-slate-200 p-5">
          <p class="font-bold text-slate-900">Ventas por periodo</p>
          <p class="text-sm text-slate-500 mt-1">Consulta por fechas.</p>
        </div>

        <div class="rounded-2xl bg-slate-50 border border-slate-200 p-5">
          <p class="font-bold text-slate-900">Gastos e ingresos</p>
          <p class="text-sm text-slate-500 mt-1">Balance básico.</p>
        </div>

        <div class="rounded-2xl bg-slate-50 border border-slate-200 p-5">
          <p class="font-bold text-slate-900">Inventario</p>
          <p class="text-sm text-slate-500 mt-1">Stock actual y bajo.</p>
        </div>
      </div>
    </div>
  </section>
</template>