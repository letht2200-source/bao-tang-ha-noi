<script setup>
import { ref, computed, watch } from 'vue'
import { Swiper, SwiperSlide } from 'swiper/vue'
import { Thumbs, FreeMode } from 'swiper/modules'
import 'swiper/css'
import 'swiper/css/free-mode'
import 'swiper/css/thumbs'

import iconLeft from '@/assets/images/icon-left.png'
import iconRight from '@/assets/images/icon-right.png'

const props = defineProps({
     images: {
          type: Array,
          default: () => [],
     },
     variant: {
          type: String,
          default: 'counter',
          validator: (v) => ['thumbs', 'counter'].includes(v),
     },
     modelValue: {
          type: Number,
          default: 0,
     },
})

const emit = defineEmits(['update:modelValue'])

const swiperModules = computed(() => (props.variant === 'thumbs' ? [Thumbs] : []))

const swiperInstance = ref(null)
const thumbsInstance = ref(null)
const currentIndex = ref(props.modelValue)

const onSwiper = (swiper) => {
     swiperInstance.value = swiper
}

const onThumbsSwiper = (swiper) => {
     thumbsInstance.value = swiper
}

const onSlideChange = (swiper) => {
     currentIndex.value = swiper.realIndex
     emit('update:modelValue', swiper.realIndex)
}

watch(
     () => props.modelValue,
     (newVal) => {
          if (newVal !== currentIndex.value && swiperInstance.value) {
               swiperInstance.value.slideToLoop(newVal)
          }
     }
)

const prev = () => swiperInstance.value?.slidePrev()
const next = () => swiperInstance.value?.slideNext()
const vwToPx = (px) => (px / 3840) * window.innerWidth
</script>

<template>
     <div class="gallery" v-if="images.length > 0">
          <button class="nav-btn" @click="prev">
               <img :src="iconLeft" class="nav-icon" alt="Previous" />
          </button>

          <div class="gallery-card">
               <div class="gallery-swiper-wrap">
                    <Swiper
                         class="gallery-swiper"
                         :modules="swiperModules"
                         :loop="true"
                         :slides-per-view="1"
                         :initial-slide="props.modelValue"
                         :thumbs="
                              props.variant === 'thumbs' ? { swiper: thumbsInstance } : undefined
                         "
                         @swiper="onSwiper"
                         @slideChange="onSlideChange"
                    >
                         <SwiperSlide v-for="(image, index) in images" :key="index">
                              <img :src="image.url" class="gallery-img" alt="" />
                         </SwiperSlide>
                    </Swiper>

                    <div v-if="props.variant === 'counter'" class="gallery-counter">
                         {{ currentIndex + 1 }}/{{ images.length }}
                    </div>
               </div>

               <div
                    class="gallery-desc"
                    v-if="images[currentIndex]?.caption"
                    v-html="images[currentIndex].caption"
               />

               <Swiper
                    v-if="props.variant === 'thumbs'"
                    class="gallery-thumbs"
                    :modules="[Thumbs, FreeMode]"
                    :slides-per-view="'auto'"
                    :space-between="vwToPx(24)"
                    :free-mode="true"
                    :watch-slides-progress="true"
                    @swiper="onThumbsSwiper"
               >
                    <SwiperSlide v-for="(image, index) in images" :key="index" class="thumb-slide">
                         <img :src="image.url" class="thumb-img" alt="" />
                    </SwiperSlide>
               </Swiper>
          </div>

          <button class="nav-btn" @click="next">
               <img :src="iconRight" class="nav-icon" alt="Next" />
          </button>
     </div>
</template>

<style scoped lang="scss">
.gallery {
     display: flex;
     align-items: center;
     justify-content: center;
     gap: vw(48);
}

.gallery-card {
     display: flex;
     flex-direction: column;
     width: vw(2400);
     gap: vw(24);
}

.gallery-swiper-wrap {
     position: relative;
     flex-shrink: 0;
}

.gallery-swiper {
     width: vw(2400);
     height: vw(1351);
     border-radius: vw(80) vw(80) 0 0;
     overflow: hidden;
     transform: translateZ(0);
     -webkit-mask-image: -webkit-radial-gradient(white, black);
     mask-image: radial-gradient(white, black);
}

.gallery-counter {
     position: absolute;
     top: vw(24);
     right: vw(24);
     padding: vw(32);
     background: rgba(0, 0, 0, 0.8);
     border-radius: vw(32);
     color: #ffffff;
     font-size: vw(40);
     line-height: 1;
     z-index: 10;
}

.gallery-img {
     width: 100%;
     height: 100%;
     object-fit: cover;
     display: block;
}

.gallery-desc {
     width: vw(2400);
     background: #333333;
     color: #ffffff;
     text-align: center;
     padding: vw(32) vw(48);
     font-size: vw(40);
     line-height: vw(48);
     border-radius: 0 0 vw(32) vw(32);
     margin-top: calc(-1 * vw(24));
}

.gallery-thumbs {
     width: vw(2400);
     flex-shrink: 0;
}

.thumb-slide {
     width: vw(328) !important;
     height: vw(199);
     border-radius: vw(32);
     overflow: hidden;
     cursor: pointer;
     flex-shrink: 0;

     border: vw(6) solid transparent;
     transition: border-color 0.2s;

     &.swiper-slide-thumb-active {
          border-color: #ffffff;
     }
}

.thumb-img {
     width: 100%;
     height: 100%;
     object-fit: cover;
     display: block;
}

.nav-btn {
     width: vw(96);
     height: vw(96);
     background: rgba(0, 0, 0, 0.3);
     border-radius: vw(12);
     border: none;
     cursor: pointer;
     display: flex;
     align-items: center;
     justify-content: center;
     flex-shrink: 0;
}

.nav-icon {
     width: vw(60);
     height: vw(60);
     object-fit: contain;
     display: block;
}
</style>
