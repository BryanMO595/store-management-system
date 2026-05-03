import { createRouter, createWebHistory } from "vue-router";

import LoginView from "../modules/auth/views/LoginView.vue";
import MainLayout from "../components/layout/MainLayout.vue";
import DashboardView from "../modules/dashboard/views/DashboardView.vue";

import ProductsView from "../modules/products/views/ProductsView.vue";
import InventoryView from "../modules/inventory/views/InventoryView.vue";
import SalesView from "../modules/sales/views/SalesView.vue";
import PurchasesView from "../modules/purchases/views/PurchasesView.vue";
import SuppliersView from "../modules/suppliers/views/SuppliersView.vue";
import ExpensesView from "../modules/expenses/views/ExpensesView.vue";
import ReportsView from "../modules/reports/views/ReportsView.vue";

const routes = [
  {
    path: "/",
    redirect: "/login",
  },
  {
    path: "/login",
    name: "login",
    component: LoginView,
  },
  {
    path: "/app",
    component: MainLayout,
    children: [
      {
        path: "",
        redirect: "/app/dashboard",
      },
      {
        path: "dashboard",
        name: "dashboard",
        component: DashboardView,
      },
      {
        path: "products",
        name: "products",
        component: ProductsView,
      },
      {
        path: "inventory",
        name: "inventory",
        component: InventoryView,
      },
      {
        path: "sales",
        name: "sales",
        component: SalesView,
      },
      {
        path: "purchases",
        name: "purchases",
        component: PurchasesView,
      },
      {
        path: "suppliers",
        name: "suppliers",
        component: SuppliersView,
      },
      {
        path: "expenses",
        name: "expenses",
        component: ExpensesView,
      },
      {
        path: "reports",
        name: "reports",
        component: ReportsView,
      },
    ],
  },
];

const router = createRouter({
  history: createWebHistory(),
  routes,
});

export default router;