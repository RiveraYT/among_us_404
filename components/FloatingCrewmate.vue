<template>
  <div class="crewmate-container" ref="crewmateRef">
    <img 
      src="/images/among_us.png" 
      alt="Among Us Crewmate"
      class="crewmate"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { gsap } from 'gsap'

const crewmateRef = ref<HTMLElement | null>(null)

onMounted(() => {
  if (crewmateRef.value) {
    // Animación de flotación vertical suave (como en Among Us)
    gsap.to(crewmateRef.value, {
      y: -20,
      duration: 4,
      ease: 'sine.inOut',
      yoyo: true,
      repeat: -1
    })
    
    // Rotación muy lenta y suave (deriva espacial)
    gsap.to(crewmateRef.value, {
      rotation: 360,
      duration: 30,
      ease: 'none',
      repeat: -1
    })
    
    // Movimiento horizontal sutil (deriva)
    gsap.to(crewmateRef.value, {
      x: 15,
      duration: 5,
      ease: 'sine.inOut',
      yoyo: true,
      repeat: -1
    })
  }
})
</script>

<style scoped>
.crewmate-container {
  position: relative;
  z-index: 5;
  width: clamp(200px, 35vw, 350px);
  height: clamp(200px, 35vw, 350px);
  display: flex;
  align-items: center;
  justify-content: center;
}

.crewmate {
  width: 100%;
  height: 100%;
  object-fit: contain;
  image-rendering: crisp-edges;
  image-rendering: -moz-crisp-edges;
  image-rendering: pixelated;
}

@media (max-width: 768px) {
  .crewmate-container {
    width: clamp(150px, 50vw, 300px);
    height: clamp(150px, 50vw, 300px);
  }
}
</style>
