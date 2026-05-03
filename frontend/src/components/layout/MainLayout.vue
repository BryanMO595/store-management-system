<template>
  <div class="min-h-screen bg-slate-100 flex">
    <Sidebar />

    <div class="flex-1 min-w-0">
      <Topbar />

      <main class="p-6">
        <RouterView />
      </main>
    </div>
  </div>
</template>

<script setup>
import Sidebar from "./Sidebar.vue";
import Topbar from "./Topbar.vue";
</script>