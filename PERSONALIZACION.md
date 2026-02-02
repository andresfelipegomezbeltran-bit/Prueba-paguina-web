# Guía de Personalización - Entorno VR 3D

## Rápido inicio

1. **Abre directamente en navegador:**
   - `index.html` - Versión estándar y ligera
   - `index-advanced.html` - Versión avanzada con HUD y estadísticas

2. **O inicia servidor local:**
   - Ejecuta `start_server.bat`
   - Abre `http://localhost:8000` en tu navegador

## Ejemplos de personalización

### 1. Cambiar el color del cielo

**En index.html**, busca:
```html
<a-sky id="sky" color="#87CEEB"></a-sky>
```

Reemplaza con otros colores:
```html
<!-- Cielo rojo atardecer -->
<a-sky id="sky" color="#ff6b4a"></a-sky>

<!-- Cielo nocturno -->
<a-sky id="sky" color="#000428"></a-sky>

<!-- Cielo púrpura -->
<a-sky id="sky" color="#9d4edd"></a-sky>
```

### 2. Cambiar color del plano

Busca:
```html
<a-plane id="main-ground" position="0 0 0" rotation="-90 0 0" width="100" height="100" color="#2d5016"></a-plane>
```

Reemplaza el color:
```html
<!-- Arena dorada -->
color="#d4a574"

<!-- Hierba verde brillante -->
color="#7cfc00"

<!-- Cemento gris -->
color="#808080"

<!-- Nieve blanca -->
color="#fffacd"
```

### 3. Cambiar escala de un modelo

Busca el modelo que quieras ajustar:
```html
<a-entity id="glb-model-1" gltf-model="url(./chibi_coven_morgana.glb)" 
    position="20 1 0" scale="1.5 1.5 1.5"></a-entity>
```

Modifica `scale`:
```html
<!-- Más grande -->
scale="2 2 2"

<!-- Más pequeño -->
scale="0.5 0.5 0.5"

<!-- Escala diferente en cada eje -->
scale="2 1 1"  <!-- 2x ancho, altura y profundidad normal -->
```

### 4. Cambiar posición de un modelo

Cambia el atributo `position`:
```html
<!-- Formato: position="X Y Z" -->

<!-- A la derecha (+ en X) -->
position="30 1 0"

<!-- Más arriba (+ en Y) -->
position="20 5 0"

<!-- Más cerca del observador (+ en Z desde cámara) -->
position="20 1 -10"

<!-- Centro del plano -->
position="0 1 0"
```

### 5. Agregar animaciones

Ejemplo de rotación:
```html
<a-entity gltf-model="url(./modelo.glb)" 
    position="0 1 0"
    animation="property: rotation; to: 0 360 0; dur: 4000; loop: true"
></a-entity>
```

Otras animaciones:
```html
<!-- Movimiento arriba-abajo -->
animation="property: position; to: 0 3 0; dur: 2000; dir: alternate; loop: true"

<!-- Escalado pulsante -->
animation="property: scale; to: 1.2 1.2 1.2; dur: 1000; dir: alternate; loop: true"

<!-- Opacidad parpadeante -->
animation="property: material.opacity; to: 0.5; dur: 1000; dir: alternate; loop: true"

<!-- Rotación en eje X -->
animation="property: rotation; to: 360 0 0; dur: 3000; loop: true"
```

### 6. Agregar nuevos modelos

Copia un modelo 3D (GLB, GLTF, STL) a la carpeta del proyecto, luego agrega:

```html
<!-- Para modelos GLB/GLTF -->
<a-entity 
    gltf-model="url(./tu-modelo.glb)"
    position="X Y Z"
    scale="1 1 1"
    rotation="0 0 0"
></a-entity>

<!-- Para modelos STL -->
<a-entity
    stl-model="src: url(./tu-modelo.stl); scale: 1"
    position="X Y Z"
    rotation="0 0 0"
></a-entity>

<!-- Para modelos OBJ -->
<a-entity
    obj-model="obj: url(./tu-modelo.obj)"
    position="X Y Z"
    scale="1 1 1"
></a-entity>
```

### 7. Cambiar la iluminación

Busca `<a-light>` y modifica:

```html
<!-- Luz principal más brillante -->
<a-light type="directional" color="white" intensity="2" position="50 80 50"></a-light>

<!-- Luz azul direccional (atardecer) -->
<a-light type="directional" color="#ff9900" intensity="1.5" position="50 30 50"></a-light>

<!-- Luz ambiental más fuerte -->
<a-light type="ambient" color="white" intensity="1.0"></a-light>

<!-- Luz puntual (tipo linterna) -->
<a-light type="point" color="yellow" intensity="2" position="0 2 0"></a-light>
```

### 8. Cambiar la velocidad de movimiento

Busca:
```html
<a-entity id="rig" movement-controls="speed: 0.1; fly: true"></a-entity>
```

Modifica `speed`:
```html
<!-- Muy lento -->
movement-controls="speed: 0.05; fly: true"

<!-- Normal -->
movement-controls="speed: 0.1; fly: true"

<!-- Rápido -->
movement-controls="speed: 0.2; fly: true"

<!-- Muy rápido -->
movement-controls="speed: 0.5; fly: true"
```

### 9. Agregar textura al plano

```html
<!-- Plano con textura de imagen -->
<a-plane
    id="main-ground"
    position="0 0 0"
    rotation="-90 0 0"
    width="100"
    height="100"
    material="src: url(https://www.example.com/textura.jpg); repeat: 10 10"
></a-plane>
```

### 10. Agregar sombras realistas

```html
<!-- Luz con sombras -->
<a-light 
    type="directional" 
    color="white" 
    intensity="1" 
    position="50 80 50"
    shadow="cast: true"
></a-light>

<!-- Objeto que proyecta sombra -->
<a-entity
    gltf-model="url(./modelo.glb)"
    position="20 1 0"
    shadow="cast: true; receive: true"
></a-entity>
```

## Paleta de colores útiles

```
Verdes:
  - #2d5016 - Verde oscuro (default plano)
  - #228b22 - Verde foresttal
  - #7cfc00 - Verde lima
  
Azules:
  - #87CEEB - Azul cielo (default)
  - #4169e1 - Azul real
  - #00bfff - Azul cielo profundo

Rojos:
  - #ff6b6b - Rojo coral
  - #ff0000 - Rojo puro
  - #ff6347 - Rojo tomate

Amarillos:
  - #ffff00 - Amarillo puro
  - #ffd700 - Oro
  - #ffea00 - Amarillo limón

Grises:
  - #808080 - Gris medio
  - #a9a9a9 - Gris oscuro
  - #d3d3d3 - Gris claro
```

## Variables útiles

```javascript
// Acceder a elementos en JavaScript
const model = document.querySelector('#glb-model-1');
const camera = document.querySelector('a-camera');
const scene = document.querySelector('a-scene');

// Cambiar propiedades dinámicamente
model.setAttribute('position', '10 5 -5');
model.setAttribute('rotation', '0 45 0');
model.setAttribute('scale', '2 2 2');

// Agregar animación programáticamente
model.setAttribute('animation', 
    'property: rotation; to: 0 360 0; dur: 5000; loop: true'
);
```

## Consejos de performance

1. **Reduce modelos complejos**: Los STL pueden ser pesados, convierte a GLTF si es posible
2. **Usa LOD (Level of Detail)**: Modelos simplificados a distancia
3. **Limita animaciones**: Usa `loop: false` cuando no sea necesario repetir
4. **Optimiza texturas**: Usa formatos comprimidos (WebP, JPEG)
5. **Desactiva sombras si es lento**: `shadow="cast: false; receive: false"`

## Exportar modelos a GLTF/GLB

Si quieres convertir tus propios modelos STL a GLTF (formato recomendado):

**Con Blender:**
1. Abre Blender
2. Importa tu archivo STL: File > Import > STL
3. Exporta como GLTF: File > Export > glTF Binary (.glb)

**Con FreeCAD:**
1. Abre tu archivo STL
2. Export As > Choose GLTF format

**Online:**
- https://product.shapediver.com/
- https://convertio.co/stl-glb/

## Recursos adicionales

- **A-Frame Documentation**: https://aframe.io/docs/
- **Three.js Examples**: https://threejs.org/examples/
- **Sketchfab Models**: https://sketchfab.com
- **Free 3D Models**: https://free3d.com, https://cgtrader.com

---

¡Diviértete creando tu entorno VR! 🎮
