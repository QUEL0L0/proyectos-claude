# Informe de reconstrucción de artefactos web

Se han reconstruido cinco proyectos web: Clash Royale Companion, Tracker de oro/plata/cripto, Gestor de Código Personal, Space Runner y FitLife Center.

## Límites conocidos
- La exportación de Claude contiene código de creación para varios artefactos y algunos parches posteriores. No contiene necesariamente el último estado de todos los archivos.
- Los proyectos reconstruidos son implementaciones nuevas y editables, no una copia exacta de los artefactos originales ni garantía de recuperar cada cambio que no se exportó.
- Clash Royale Companion usa datos locales de demostración; no consulta la cuenta real del jugador ni la API oficial de Supercell.
- El tracker consulta CoinGecko y gold-api.com si hay conexión. Las APIs pueden limitar peticiones o cambiar. Los valores de respaldo son referencias de demostración, no cotizaciones actuales.
- FitLife usa datos ficticios de contacto y horarios de ejemplo. La política de privacidad es una plantilla, no asesoramiento legal.
- Los proyectos se han diseñado sin dependencias de compilación. Los recursos tipográficos externos son opcionales; el sistema usa fuentes alternativas si no hay Internet.

## Pruebas recomendadas
Abrir cada `index.html` en Chrome/Firefox/Edge; comprobar navegación, controles, formularios, persistencia local, importación/exportación y comportamiento en móvil. El tracker requiere conexión para datos de mercado.
