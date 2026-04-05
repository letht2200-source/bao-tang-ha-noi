<script setup>
import { onMounted } from 'vue'
import { RouterLink } from 'vue-router'
import { useResourceStore } from '@/stores/resourceStore'

const resourceStore = useResourceStore()

onMounted(() => {
     resourceStore.fetchAllData()
})
</script>

<template>
     <div class="intro">
          <div class="logo"></div>
          <RouterLink class="btn" :to="{ name: 'home' }">Khám phá</RouterLink>
     </div>
</template>

<style scoped lang="scss">
.intro {
     width: vw(3840);
     height: vw(2160);
     background-image: url(./assets/bg.png);
     background-size: contain;
     position: relative;
     overflow: hidden;
}
.logo {
     width: vw(224);
     height: vw(173);
     background-image: url(assets/logo.png);
     background-size: contain;
     position: absolute;
     top: vw(48);
     left: vw(48);
}
.btn {
     width: vw(1125);
     height: vw(347);
     background-image: url(assets/btn-surface.png);
     background-size: contain;
     position: absolute;
     bottom: vw(24);
     left: 50%;
     transform: translateX(-50%);
     display: flex;
     align-items: center;
     justify-content: center;
     color: #ffff;
     font-size: vw(119);
     line-height: 120%;
}
</style>
