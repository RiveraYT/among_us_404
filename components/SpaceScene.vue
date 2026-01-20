<template>
  <div class="space-scene">
    <div class="stars" ref="starsContainer"></div>
    <FloatingCrewmate />
    <div class="message">
      <h1>Servidor inhabilitado</h1>
    </div>
    <AudioPlayer />
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'

const starsContainer = ref<HTMLElement | null>(null)

onMounted(() => {
  // Generar estrellas aleatorias (estilo Among Us - simples y pequeñas)
  if (starsContainer.value) {
    for (let i = 0; i < 150; i++) {
      const star = document.createElement('div')
      star.className = 'star'
      star.style.left = `${Math.random() * 100}%`
      star.style.top = `${Math.random() * 100}%`
      star.style.animationDelay = `${Math.random() * 3}s`
      
      // Estrellas pequeñas como en Among Us
      const size = Math.random() > 0.7 ? 3 : 2
      star.style.width = `${size}px`
      star.style.height = `${size}px`
      
      starsContainer.value.appendChild(star)
    }
  }
})
</script>

<style scoped>
.space-scene {
  position: relative;
  width: 100vw;
  height: 100vh;
  background: #000000;
  overflow: hidden;
  display: flex;
  align-items: center;
  justify-content: center;
}

.stars {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  z-index: 1;
}

.star {
  position: absolute;
  background: white;
  border-radius: 50%;
  animation: twinkle 4s infinite ease-in-out;
}

@keyframes twinkle {
  0%, 100% {
    opacity: 0.4;
  }
  50% {
    opacity: 1;
  }
}

.message {
  position: absolute;
  bottom: 15%;
  z-index: 10;
  text-align: center;
}

.message h1 {
  color: #ffffff;
  font-family: 'Press Start 2P', 'Courier New', monospace;
  font-size: clamp(1.2rem, 3.5vw, 2.5rem);
  text-shadow: 2px 2px 0px #000000;
  letter-spacing: 1px;
  animation: none;
}

@media (max-width: 768px) {
  .message h1 {
    font-size: clamp(0.9rem, 4.5vw, 1.8rem);
    padding: 0 20px;
  }
}
</style>
