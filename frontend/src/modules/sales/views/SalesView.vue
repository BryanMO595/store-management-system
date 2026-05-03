<template>
  <section class="space-y-6">
    <div class="bg-white rounded-3xl p-8 shadow-sm border border-slate-200">
      <p class="text-sm font-semibold text-emerald-600 uppercase tracking-wide">
        Módulo en desarrollo
      </p>

      <h1 class="mt-3 text-3xl font-bold text-slate-900">
        Registro de ventas
      </h1>

      <p class="mt-3 text-slate-500 max-w-3xl">
        En esta sección se registrarán las ventas de la tienda, permitiendo
        agregar productos, validar stock disponible, calcular totales, seleccionar
        método de pago y descontar inventario automáticamente.
      </p>

      <div class="mt-8 grid grid-cols-1 md:grid-cols-3 gap-4">
        <div class="rounded-2xl bg-slate-50 border border-slate-200 p-5">
          <p class="font-bold text-slate-900">Nueva venta</p>
          <p class="text-sm text-slate-500 mt-1">Captura rápida de productos.</p>
        </div>

        <div class="rounded-2xl bg-slate-50 border border-slate-200 p-5">
          <p class="font-bold text-slate-900">Método de pago</p>
          <p class="text-sm text-slate-500 mt-1">Efectivo, tarjeta o transferencia.</p>
        </div>

        <div class="rounded-2xl bg-slate-50 border border-slate-200 p-5">
          <p class="font-bold text-slate-900">Stock automático</p>
          <p class="text-sm text-slate-500 mt-1">Descuento de inventario al vender.</p>
        </div>
      </div>
    </div>
  </section>
</template>