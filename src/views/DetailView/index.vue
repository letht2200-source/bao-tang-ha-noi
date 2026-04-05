<script setup>
import { onMounted, ref, computed } from 'vue'
import { useRoute } from 'vue-router'
import { useResourceStore } from '@/stores/resourceStore'
import BaseModal from '@/components/BaseModal.vue'
import BaseImgGallery from '@/components/BaseImgGallery.vue'
import placeholderImg from '@/assets/images/placeholder-img.jpg'

const route = useRoute()
const resourceStore = useResourceStore()
const resource = ref(null)
const showSoilModal = ref(false)
const showUsageModal = ref(false)
const galleryIndex = ref(0)
const thumbnailSrc = ref(placeholderImg)
const soilProfileSrc = ref(placeholderImg)

const handleThumbnailError = () => {
     thumbnailSrc.value = placeholderImg
}
const handleSoilProfileError = () => {
     soilProfileSrc.value = placeholderImg
}

const isSoil = computed(() => resource.value?.categoryId === 1)

onMounted(() => {
     const id = route.params.id
     const data = resourceStore.getResourceTypeById(id)
     resource.value = data
     thumbnailSrc.value = data?.thumbnailDetailUrl || placeholderImg
     soilProfileSrc.value = data?.soilProfileUrl || placeholderImg
     console.log(`💎 Chi tiết ResourceType (ID: ${id}):`, data)
})
</script>

<template>
     <div class="detail-view" v-if="resource">
          <div class="info-panel">
               <div class="info-panel-content">
                    <div class="content-title" v-html="resource.nameHtml"></div>
                    <div class="content-desc" v-html="resource.descriptionHtml"></div>
               </div>
               <div class="info-panel-actions" v-if="isSoil">
                    <div class="actions-item" @click="showSoilModal = true">
                         <div class="actions-item-icon icon-soil"></div>
                         <div class="actions-item-text">Phẫu diện đất</div>
                    </div>
                    <div class="actions-item" @click="showUsageModal = true">
                         <div class="actions-item-icon icon-pickaxe"></div>
                         <div class="actions-item-text">Khai thác và sử dụng</div>
                    </div>
               </div>
               <div class="info-panel-back" @click="$router.back()">
                    <div class="back-icon"></div>
                    <div class="back-text">Quay lại</div>
               </div>
          </div>
          <div class="visual-panel">
               <div
                    class="visual-panel-thumbnail"
                    v-show="isSoil"
                    :style="{ backgroundImage: `url(${thumbnailSrc})` }"
               >
                    <!-- img ẩn để bắt lỗi load ảnh của background-image -->
                    <img :src="thumbnailSrc" style="display: none" @error="handleThumbnailError" />
               </div>
               <div class="visual-panel-gallery" v-show="!isSoil">
                    <BaseImgGallery
                         variant="counter"
                         v-model="galleryIndex"
                         :images="
                              resource.ImageGallery.map((img) => ({
                                   url: img.imgUrl,
                                   caption: img.descriptionHtml,
                              }))
                         "
                    />
                    <div class="gallery-btn" @click="showUsageModal = true">
                         <div class="gallery-btn-icon"></div>
                         <div class="gallery-btn-text">Xem album ảnh</div>
                    </div>
               </div>
          </div>

          <BaseModal v-model="showSoilModal">
               <div class="soil-modal-content">
                    <img
                         :src="soilProfileSrc"
                         class="soil-profile-img"
                         @error="handleSoilProfileError"
                    />
               </div>
          </BaseModal>

          <BaseModal v-model="showUsageModal">
               <BaseImgGallery
                    variant="thumbs"
                    v-model="galleryIndex"
                    :images="
                         resource.ImageGallery.map((img) => ({
                              url: img.imgUrl,
                              caption: img.descriptionHtml,
                         }))
                    "
               />
          </BaseModal>
     </div>
</template>

<style scoped lang="scss">
.gallery-btn-icon {
     background-image: url(./assets/icon-img-gallery.png);
     background-size: contain;
     width: vw(40);
     height: vw(40);
}
.gallery-btn-text {
     font-size: vw(48);
     line-height: 120%;
     color: var(--color-secondary);
}
.gallery-btn {
     display: flex;
     align-items: center;
     gap: vw(16);
     padding: vw(32);
     background: #f9faf5;
     box-shadow: vw(8) vw(7) vw(15) rgba(0, 0, 0, 0.35);
     border-radius: vw(40);
}
.visual-panel {
     flex: 1;
     position: relative;
     background-image: url(./assets/thumbnail-surface.png);
     background-size: contain;
     background-repeat: no-repeat;
     background-position: center;
}

.visual-panel-thumbnail {
     width: 100%;
     height: 100%;
     background-size: cover;
     background-position: center;
     background-repeat: no-repeat;
     border-radius: vw(80);
}

.visual-panel-gallery {
     width: 100%;
     height: 100%;
     display: flex;
     flex-direction: column;
     justify-content: center;
     align-items: center;
     gap: vw(64);
}

.back-text {
     font-size: vw(48);
     line-height: 120%;
}
.back-icon {
     background-image: url(./assets/icon-back-arrow.png);
     background-size: contain;
     background-position: center;
     background-repeat: no-repeat;
     width: vw(64);
     height: vw(64);
}
.info-panel-back {
     display: flex;
     justify-content: center;
     align-items: center;
     gap: vw(16);
     padding: vw(52) 0;
     border-top: vw(4) solid #d7d7d7;
     color: inherit;
     text-decoration: none;
}
.icon-soil {
     background-image: url(./assets/icon-soil.png);
}
.icon-pickaxe {
     background-image: url(./assets/icon-pickaxe.png);
}
.actions-item-icon {
     width: vw(80);
     height: vw(80);
     background-size: contain;
}
.actions-item-text {
     font-size: vw(48);
     line-height: 120%;
}
.actions-item {
     background-image: url(./assets/actions-surface.png);
     background-size: 100% 100%;
     border-radius: vw(40);
     padding: vw(48);
     display: flex;
     align-items: center;
     gap: vw(20);
}

.info-panel-actions {
     display: flex;
     flex-direction: column;
     gap: vw(40);
     border-top: vw(4) solid #d7d7d7;
     padding-top: vw(56);
}
.content-desc {
     font-size: vw(51);
     line-height: 150%;
     text-align: justify;
     overflow-y: auto;
     padding-right: vw(49);

     &::-webkit-scrollbar {
          width: vw(22);
     }
     &::-webkit-scrollbar-track {
          background-color: #c1c8c0;
          background-clip: content-box;
          border-left: vw(5.5) solid transparent;
          border-right: vw(5.5) solid transparent;
     }
     &::-webkit-scrollbar-thumb {
          background-color: var(--color-secondary);
          border-radius: vw(11);
     }
}
.content-title {
     font-weight: 700;
     font-size: vw(69);
     line-height: 120%;
}
.info-panel {
     display: flex;
     flex-direction: column;
     justify-content: space-between;
     gap: vw(56);
     max-width: vw(900);
}
.info-panel-content {
     display: flex;
     flex-direction: column;
     gap: vw(24);
     flex: 1;
     overflow: hidden;
}

.detail-view {
     position: relative;
     background-color: #f9faf5;
     display: flex;
     gap: vw(48);
     width: vw(3840);
     height: vw(2160);
     padding: vw(48);
}

.soil-modal-content {
     position: absolute;
     top: vw(325);
     left: 50%;
     transform: translateX(-50%);
}

.soil-profile-img {
     max-height: vw(1511);
     border-radius: vw(40);
     object-fit: cover;
     display: block;
}
</style>
