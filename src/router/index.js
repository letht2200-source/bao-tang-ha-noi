import { createRouter, createWebHistory } from 'vue-router'
import IntroView from '../views/IntroView/index.vue'
import HomeView from '../views/HomeView/index.vue'
import ListView from '../views/ListView/index.vue'
import DetailView from '../views/DetailView/index.vue'

const router = createRouter({
     history: createWebHistory(import.meta.env.BASE_URL),
     routes: [
          {
               path: '/',
               name: 'intro',
               component: IntroView,
          },
          {
               path: '/home',
               name: 'home',
               component: HomeView,
          },
          {
               path: '/list/:id',
               name: 'list',
               component: ListView,
          },
          {
               path: '/detail/:id',
               name: 'detail',
               component: DetailView,
          },
     ],
})

export default router
