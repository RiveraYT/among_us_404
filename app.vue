<template>
  <NuxtLayout>
    <SpaceScene />
  </NuxtLayout>
</template>

<script setup lang="ts">
useHead({
  title: 'Among Us - Servidor Inhabilitado',
  meta: [
    { name: 'description', content: 'Tripulante expulsado al espacio' }
  ]
})
</script>

<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  margin: 0;
  padding: 0;
  overflow: hidden;
  font-family: 'Press Start 2P', 'Courier New', monospace;
}

html, body, #__nuxt {
  height: 100%;
  width: 100%;
}
</style>
