<template>
  <section class="space-y-6">
    <div class="bg-white rounded-3xl p-8 shadow-sm border border-slate-200">
      <p class="text-sm font-semibold text-emerald-600 uppercase tracking-wide">
        Módulo en desarrollo
      </p>

      <h1 class="mt-3 text-3xl font-bold text-slate-900">
        Compras a proveedores
      </h1>

      <p class="mt-3 text-slate-500 max-w-3xl">
        En esta sección se registrarán las compras realizadas a proveedores,
        incluyendo productos adquiridos, cantidades, costos unitarios, subtotales
        y actualización automática del inventario.
      </p>

      <div class="mt-8 grid grid-cols-1 md:grid-cols-3 gap-4">
        <div class="rounded-2xl bg-slate-50 border border-slate-200 p-5">
          <p class="font-bold text-slate-900">Nueva compra</p>
          <p class="text-sm text-slate-500 mt-1">Registro de abastecimiento.</p>
        </div>

        <div class="rounded-2xl bg-slate-50 border border-slate-200 p-5">
          <p class="font-bold text-slate-900">Detalle de compra</p>
          <p class="text-sm text-slate-500 mt-1">Productos, cantidades y costos.</p>
        </div>

        <div class="rounded-2xl bg-slate-50 border border-slate-200 p-5">
          <p class="font-bold text-slate-900">Entrada de inventario</p>
          <p class="text-sm text-slate-500 mt-1">Actualización automática de stock.</p>
        </div>
      </div>
    </div>
  </section>
</template>