# Entorno VR 3D con A-Frame

## Descripción
Entorno virtual de realidad virtual desarrollado con A-Frame que incluye:
- **Plano**: 100m x 100m
- **Cúpula del cielo**: Simula el horizonte infinito
- **Modelos 3D**: 
  - Modelo GLB (chibi_coven_morgana.glb) - Con rotación automática
  - Modelo STL (chibi_coven_morgana.stl) - Convertido dinámicamente
  - Segundo modelo GLB - Con animación de movimiento

## Estructura de archivos
```
├── index.html                      # Archivo principal (abre en navegador)
├── chibi_coven_morgana.glb         # Modelo 3D en formato GLTF
├── chibi_coven_morgana.stl         # Modelo 3D en formato STL
├── convert_stl.bat                 # Script de ayuda para conversión (opcional)
└── README.md                       # Este archivo
```

## Cómo usar

### Opción 1: Navegador Local (Recomendado)
1. Abre `index.html` directamente en tu navegador web
2. Usa WASD para moverte o un headset VR si tienes uno conectado

### Opción 2: Servidor Local
Si tienes problemas con CORS, ejecuta un servidor local:

**Con Python 3:**
```bash
python -m http.server 8000
```

**Con Node.js:**
```bash
npx http-server
```

Luego abre: `http://localhost:8000` en tu navegador

### Opción 3: Headset VR
Si tienes un Meta Quest, Valve Index, HTC Vive, etc.:
1. Accede a la URL donde está alojado el proyecto
2. Entra en modo VR desde tu navegador
3. Usa los controles del headset para explorar

## Características del entorno

### Plano principal
- Dimensiones: 100m × 100m
- Color verde oscuro (#2d5016)
- Incluye una malla visual para referencia de escala
- Muros invisibles en los bordes para limitar el movimiento

### Iluminación
- Luz direccional (sol)
- Luz ambiental para evitar sombras excesivas
- Cielo azul dinámico

### Modelos 3D
1. **Modelo GLB #1** (Posición: 20, 1, 0)
   - Rota 360° continuamente
   - Escala: 1:1

2. **Modelo STL** (Posición: -20, 1, 0)
   - Cargado dinámicamente usando STLLoader
   - Color rojo (#ff6b6b)
   - Rotado 45°

3. **Modelo GLB #2** (Posición: 0, 1, 20)
   - Animación de flotación vertical
   - Escala: 0.8:1

### Objetos de referencia
- Caja roja (5×5×5m)
- Esfera azul (radio 2.5m)
- Cilindro verde (radio 2.5m, altura 5m)

## Personalización

### Cambiar posiciones de modelos
En `index.html`, busca las secciones de `<a-entity>` y modifica el atributo `position`:
```html
<a-entity position="X Y Z" ...></a-entity>
```

Donde:
- **X**: Eje horizontal (izquierda-derecha)
- **Y**: Eje vertical (arriba-abajo)
- **Z**: Eje profundidad (cerca-lejos)

### Cambiar escala de modelos
Modifica el atributo `scale`:
```html
<a-entity scale="1 1 1" ...></a-entity>
```

### Cambiar color del cielo
Busca la sección `<a-sky>` y cambia el atributo `color`:
```html
<a-sky color="#87CEEB"></a-sky>
```

### Cambiar color del plano
Busca el `<a-plane id="main-ground">` y modifica:
```html
<a-plane color="#2d5016" ...></a-plane>
```

## Requisitos técnicos

- Navegador moderno compatible con WebGL
- Conexión a internet (para cargar librerías de CDN)
- Para VR: Headset VR compatible (Meta Quest, Valve Index, etc.)
- Opcional: Servidor web local (si encuentras problemas de CORS)

## Navegación

### Con teclado
- **W/A/S/D**: Movimiento
- **Espacio**: Saltar
- **Mouse**: Mirar alrededor

### Con headset VR
- Usa los controles analógicos para movimiento
- Usa el trackpad o joystick para dirección

## Archivos de 3D

Los modelos 3D se cargan desde:
- **GLB**: Formato moderno GLTF binario (recomendado)
- **STL**: Formato de geometría 3D (convertido dinámicamente)

Para agregar más modelos:
1. Coloca los archivos en la misma carpeta que `index.html`
2. Agrega una nueva entidad `<a-entity>` con la ruta del archivo

## Solución de problemas

### Los modelos no se ven
- Verifica que los archivos `chibi_coven_morgana.glb` y `chibi_coven_morgana.stl` estén en la misma carpeta
- Abre la consola del navegador (F12) para ver errores
- Prueba con un servidor local si ves errores de CORS

### VR no funciona
- Asegúrate de que tu headset esté conectado y reconocido
- Actualiza los drivers de tu headset
- Usa un navegador compatible (Brave, Firefox, Edge)

### Performance lenta
- Reduce la calidad del navegador
- Desactiva las animaciones si es necesario
- Cierra otras pestañas

## Recursos útiles

- **A-Frame**: https://aframe.io/docs/
- **Three.js**: https://threejs.org/
- **Modelos 3D**: https://sketchfab.com, https://free3d.com
- **Editor A-Frame**: https://aframe.io/aframe-inspector/

## Licencia
Proyecto educativo - Libre para modificar y distribuir

---

**Última actualización**: Febrero 2026
