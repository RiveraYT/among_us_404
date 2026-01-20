<template>
  <div class="audio-player" v-if="audioExists">
    <audio 
      ref="audioRef" 
      loop 
      preload="none"
    >
      <source src="/audio/space-music.mp3" type="audio/mpeg">
    </audio>
    
    <button 
      @click="togglePlay" 
      class="audio-control"
      :class="{ playing: isPlaying }"
      title="Reproducir/Pausar música"
    >
      <span v-if="isPlaying">🔊</span>
      <span v-else>🔇</span>
    </button>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'

const audioRef = ref<HTMLAudioElement | null>(null)
const isPlaying = ref(false)
const audioExists = ref(false)

const togglePlay = () => {
  if (audioRef.value) {
    if (isPlaying.value) {
      audioRef.value.pause()
      isPlaying.value = false
    } else {
      audioRef.value.play().catch((error) => {
        console.log('Error al reproducir:', error)
        isPlaying.value = false
      })
      isPlaying.value = true
    }
  }
}

onMounted(() => {
  // Verificar si el archivo de audio existe
  fetch('/audio/space-music.mp3', { method: 'HEAD' })
    .then(response => {
      if (response.ok) {
        audioExists.value = true
        // Intentar reproducir automáticamente después de un pequeño delay
        setTimeout(() => {
          if (audioRef.value) {
            const playPromise = audioRef.value.play()
            
            if (playPromise !== undefined) {
              playPromise
                .then(() => {
                  isPlaying.value = true
                })
                .catch(() => {
                  // Autoplay bloqueado por el navegador
                  isPlaying.value = false
                })
            }
          }
        }, 1000)
      }
    })
    .catch(() => {
      audioExists.value = false
    })
})
</script>

<style scoped>
.audio-player {
  position: fixed;
  bottom: 30px;
  right: 30px;
  z-index: 100;
}

.audio-control {
  background: rgba(255, 255, 255, 0.1);
  border: 2px solid rgba(255, 255, 255, 0.3);
  border-radius: 50%;
  width: 60px;
  height: 60px;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  font-size: 24px;
  transition: all 0.3s ease;
  backdrop-filter: blur(10px);
}

.audio-control:hover {
  background: rgba(255, 255, 255, 0.2);
  border-color: rgba(255, 255, 255, 0.5);
  transform: scale(1.1);
}

.audio-control.playing {
  animation: pulse 2s infinite;
}

@keyframes pulse {
  0%, 100% {
    box-shadow: 0 0 10px rgba(0, 150, 255, 0.5);
  }
  50% {
    box-shadow: 0 0 20px rgba(0, 150, 255, 0.8);
  }
}

@media (max-width: 768px) {
  .audio-player {
    bottom: 20px;
    right: 20px;
  }
  
  .audio-control {
    width: 50px;
    height: 50px;
    font-size: 20px;
  }
}
</style>
