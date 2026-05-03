<template>
  <header class="h-20 bg-white border-b border-slate-200 px-6 flex items-center justify-between">
    <div>
      <p class="text-sm text-slate-500">Panel administrativo</p>
      <h2 class="text-2xl font-bold text-slate-900">Dashboard general</h2>
    </div>

    <div class="flex items-center gap-4">
      <button class="hidden sm:block px-4 py-2 rounded-xl bg-slate-100 text-slate-700 font-medium">
        Exportar reporte
      </button>

      <div class="flex items-center gap-3">
        <div class="w-11 h-11 rounded-full bg-emerald-500 flex items-center justify-center font-bold text-slate-950">
          B
        </div>
        <div class="hidden sm:block">
          <p class="font-semibold text-slate-900">Bryan Admin</p>
          <p class="text-xs text-slate-500">Administrador</p>
        </div>
      </div>
    </div>
  </header>
</template>