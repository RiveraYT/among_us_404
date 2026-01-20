# Among Us - Space Scene 🚀

Proyecto web creado con Nuxt 3 que muestra una escena espacial inspirada en Among Us, donde un tripulante azul flota en el espacio exterior.

## 🎮 Características

- **Escena espacial**: Fondo negro con estrellas titilantes
- **Tripulante flotante**: Personaje estilo Among Us con animaciones suaves
- **Animaciones GSAP**: Rotación, flotación y respiración del personaje
- **Audio espacial**: Música de fondo con control de reproducción
- **Diseño responsive**: Compatible con desktop y móvil
- **Tipografía retro**: Fuente estilo videojuego

## 📁 Estructura del Proyecto

```
among-us-space/
├── assets/
│   └── css/
│       └── main.css          # Estilos globales
├── components/
│   ├── SpaceScene.vue        # Componente principal de la escena
│   ├── FloatingCrewmate.vue  # Tripulante animado
│   └── AudioPlayer.vue       # Reproductor de audio
├── public/
│   ├── audio/
│   │   └── space-music.mp3   # Música de fondo (agregar tu archivo)
│   └── images/               # Imágenes adicionales
├── app.vue                   # Punto de entrada de la aplicación
├── nuxt.config.ts            # Configuración de Nuxt
└── package.json              # Dependencias
```

## 🚀 Instalación

```bash
# Instalar dependencias
npm install

# Modo desarrollo
npm run dev

# Compilar para producción
npm run build

# Vista previa de producción
npm run preview
```

## 🎵 Audio

**IMPORTANTE**: Debes agregar tu archivo de música en:
```
public/audio/space-music.mp3
```

Puedes usar música royalty-free de:
- [Pixabay Music](https://pixabay.com/music/)
- [Free Music Archive](https://freemusicarchive.org/)
- [Incompetech](https://incompetech.com/)

Busca términos como: "space ambient", "sci-fi music", "among us style"

## 🎨 Personalización

### Cambiar color del tripulante

Edita components/FloatingCrewmate.vue - cambia el color #0D5EAF

### Ajustar velocidad de animación

Edita components/FloatingCrewmate.vue en la sección onMounted()

### Modificar el mensaje

Edita components/SpaceScene.vue

## 📱 Compatibilidad

- ✅ Chrome/Edge (últimas versiones)
- ✅ Firefox (últimas versiones)
- ✅ Safari (últimas versiones)
- ✅ Dispositivos móviles

## 🛠️ Tecnologías

- **Nuxt 3**: Framework Vue.js
- **GSAP**: Librería de animaciones
- **TypeScript**: Tipado estático
- **CSS3**: Animaciones y estilos

---

Creado con ❤️ usando Nuxt 3
