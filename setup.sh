#!/bin/bash

echo "🚀 Among Us Space - Setup Script"
echo "================================="
echo ""

# Verificar si existe el archivo de audio
if [ ! -f "public/audio/space-music.mp3" ]; then
    echo "⚠️  ADVERTENCIA: No se encontró el archivo de audio"
    echo "   Por favor, agrega tu archivo de música en:"
    echo "   public/audio/space-music.mp3"
    echo ""
    echo "   Lee las instrucciones en: public/audio/LEER-PRIMERO.md"
    echo ""
fi

echo "✅ Proyecto listo para ejecutar"
echo ""
echo "Comandos disponibles:"
echo "  npm run dev      - Iniciar servidor de desarrollo"
echo "  npm run build    - Compilar para producción"
echo "  npm run preview  - Vista previa de producción"
echo ""
