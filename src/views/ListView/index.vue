<script setup>
import { onMounted, ref, computed } from 'vue'
import { useRoute } from 'vue-router'
import { useResourceStore } from '@/stores/resourceStore'
import placeholderImg from '@/assets/images/placeholder-img.jpg'

const route = useRoute()
const resourceStore = useResourceStore()
const listItems = ref([])

const handleImageError = (e) => {
     e.target.src = placeholderImg
}

const contentTitle = computed(() => {
     const categoryId = route.params.id
     const count = listItems.value.length
     if (categoryId === '1') return `Danh sách ${count} loại đất`
     if (categoryId === '2') return `Danh sách ${count} loại khoáng sản`
     return `Danh sách ${count} mục`
})

onMounted(() => {
     const categoryId = route.params.id
     listItems.value = resourceStore.getResourceTypesByCategoryId(categoryId)
})
</script>

<template>
     <div class="list-view">
          <div class="container">
               <div class="content">
                    <div class="content-title">{{ contentTitle }}</div>
                    <div :class="['content-list', { 'has-overflow': listItems.length > 5 }]">
                         <RouterLink
                              v-for="item in listItems"
                              :key="item.id"
                              :to="{ name: 'detail', params: { id: item.id } }"
                              class="list-item"
                         >
                              <div class="item-name" v-html="item.nameHtml"></div>
                              <img
                                   :src="item.thumbnailListUrl"
                                   class="item-thumb"
                                   @error="handleImageError"
                              />
                         </RouterLink>
                    </div>
               </div>
               <RouterLink :to="{ name: 'home' }" class="back-btn">
                    <div class="back-btn-icon"></div>
                    <div class="back-btn-text">Quay lại</div>
               </RouterLink>
          </div>
     </div>
</template>

<style scoped lang="scss">
.list-view {
     width: vw(3840);
     height: vw(2160);
     background-image: url(./assets/bg.png);
     background-size: contain;
     position: relative;
}
.container {
     position: absolute;
     bottom: vw(48);
     left: vw(88);

     display: flex;
     flex-direction: column;
     gap: vw(48);
}
.content {
     display: flex;
     flex-direction: column;
     justify-content: flex-end;
     padding: vw(48);
     gap: vw(40);
     border: vw(3) solid #c1c8c0;
     border-radius: vw(80);
}
.content-title {
     font-weight: 700;
     font-size: vw(69);
     line-height: 120%;
     text-align: center;
}
.back-btn {
     width: fit-content;
     display: flex;
     align-items: center;
     gap: vw(16);
     padding: vw(32);
     background: #f9faf5;
     box-shadow: vw(8) vw(7) vw(15) rgba(0, 0, 0, 0.35);
     border-radius: vw(40);
}
.back-btn-icon {
     background-image: url(./assets/icon-back-arrow.png);
     background-size: contain;
     width: vw(40);
     height: vw(40);
}
.back-btn-text {
     font-size: vw(48);
     line-height: 120%;
     color: var(--color-secondary);
}
.list-item {
     display: flex;
     align-items: center;
     gap: vw(24);
     color: inherit;
     text-decoration: none;
     padding: vw(24) vw(24) vw(24) vw(48);
     background: rgba(255, 255, 255, 0.6);
     box-shadow: 0px 0px 36px rgba(0, 0, 0, 0.45);
     backdrop-filter: blur(32px);
     border-radius: vw(80);
}
.item-name {
     font-weight: 600;
     font-size: vw(58);
     line-height: 120%;
     width: vw(528);
}
.item-thumb {
     width: vw(513);
     height: vw(272);
     border-radius: vw(56);
     object-fit: cover;
     display: block;
}
.content-list {
     display: flex;
     flex-direction: column;
     gap: vw(24);
     max-height: vw(1696);
     padding: 0 vw(40);
     margin: 0 vw(-40);

     &.has-overflow {
          overflow-y: auto;
          -ms-overflow-style: none; /* IE and Edge */
          scrollbar-width: none; /* Firefox */
          &::-webkit-scrollbar {
               display: none; /* Webkit browsers */
          }

          &::after {
               content: '';
               display: block;
               height: vw(40);
               flex-shrink: 0;
          }
     }
}
</style>
