<script setup>
import { useResourceStore } from '@/stores/resourceStore'
import { RouterLink } from 'vue-router'

const resourceStore = useResourceStore()
const categories = resourceStore.getCategoriesOnly()
</script>

<template>
     <div class="home">
          <div class="nav">
               <RouterLink
                    v-for="category in categories"
                    :key="category.id"
                    :to="{ name: 'list', params: { id: category.id } }"
                    :class="['nav-item', `item-${category.sortOrder}`]"
               >
                    <div class="item-icon"></div>
                    <div class="item-text">{{ category.name }}</div>
               </RouterLink>
          </div>
     </div>
</template>

<style scoped lang="scss">
.home {
     width: vw(3840);
     height: vw(2160);
     background-image: url(./assets/bg.png);
     background-size: contain;
     position: relative;
     overflow: hidden;
}
.nav {
     position: absolute;
     bottom: vw(112);
     left: 50%;
     transform: translateX(-50%);
     display: flex;
     gap: vw(48);
}
.nav-item {
     width: vw(1216);
     height: vw(360);
     display: flex;
     justify-content: center;
     align-items: center;
     gap: vw(48);
     font-weight: 700;
     font-size: vw(119);
     line-height: 120%;
     border-radius: vw(999);
     box-shadow: 0px 0px 36px rgba(0, 0, 0, 0.45);
     backdrop-filter: blur(32px);
}
.item-icon {
     width: vw(136);
     height: vw(136);
     background-size: contain;
     background-position: center;
     background-repeat: no-repeat;
}
.item-1 {
     background: rgba(174, 187, 85, 0.6);
}
.item-2 {
     background: rgba(144, 186, 153, 0.6);
}
.item-1 .item-icon {
     background-image: url(./assets/icon-pickaxe.png);
     background-size: contain;
}
.item-2 .item-icon {
     background-image: url(./assets/icon-soil.png);
     background-size: contain;
}
</style>
