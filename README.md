# Proyectos

Repositorio público para reunir 32 programas Java y cinco proyectos web reconstruidos.

## Cómo completar la publicación

1. Sube el archivo **codigos_claude_completos.zip** a la raíz del repositorio.
2. GitHub Actions lo extraerá y organizará automáticamente en las carpetas `java/`, `web/`, `originales/` y `documentacion/`.
3. El mismo proceso publicará los cinco proyectos web mediante GitHub Pages y retirará el ZIP del repositorio después de extraerlo.

El proceso automático ya está preparado en [importar-proyectos.yml](.github/workflows/importar-proyectos.yml). La publicación todavía no se ha ejecutado porque el ZIP aún no está en el repositorio.

## Estructura prevista

- `java/src/`: programas Java Swing.
- `java/originales/`: artefactos fuente originales recuperados.
- `web/`: cinco proyectos web y página índice.
- `originales/web/`: exportaciones originales de los proyectos web.
- `documentacion/`: inventario, informes y pruebas.

## Notas importantes

- Los programas Java/Swing requieren JDK 17 o posterior y se ejecutan localmente; GitHub Pages no ejecuta aplicaciones Java de escritorio.
- Algunos programas son reconstrucciones hechas a partir de fragmentos, parches o artefactos incompletos. No todos son copias exactas de los proyectos originales.
- Los proyectos web pueden depender de servicios externos o APIs y sus límites se describen en sus respectivos README.
