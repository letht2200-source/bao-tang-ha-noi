<script setup>
const model = defineModel({ default: false })

const closeModal = () => {
     model.value = false
}
</script>

<template>
     <Teleport to="body">
          <div v-if="model" class="modal-overlay" @click.self="closeModal">
               <!-- Slot căn giữa màn hình -->
               <div class="modal-container">
                    <slot></slot>
               </div>

               <!-- Nút đóng cố định bên dưới -->
               <button class="close-btn" @click="closeModal">
                    <div class="close-icon"></div>
                    <span class="close-text">Đóng</span>
               </button>
          </div>
     </Teleport>
</template>

<style scoped lang="scss">
.modal-overlay {
     position: fixed;
     top: 0;
     left: 0;
     width: 100vw;
     height: 100vh;
     background-color: #1a1c1a;
     z-index: 9999;

     display: flex;
     justify-content: center;
     align-items: center;
}

.modal-container {
     display: flex;
     justify-content: center;
     align-items: center;
}

.close-btn {
     position: absolute;
     bottom: vw(41);
     left: 50%;
     transform: translateX(-50%);

     display: flex;
     align-items: center;
     justify-content: center;
     gap: vw(16);
     padding: vw(32);

     background: #f9faf5;
     box-shadow: vw(8) vw(7) vw(15) rgba(0, 0, 0, 0.35);
     border-radius: vw(40);
     border: none;
     cursor: pointer;
}

.close-icon {
     width: vw(40);
     height: vw(40);
     background-image: url(@/assets/images/icon-close.png);
     background-size: contain;
     background-repeat: no-repeat;
     background-position: center;
}

.close-text {
     font-size: vw(48);
     line-height: 120%;
     color: var(--color-secondary);
     font-weight: 500;
}
</style>
