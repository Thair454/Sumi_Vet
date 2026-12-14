# Página pública independiente · Sumi Vet Connect

Esta versión permite mantener **el sistema privado únicamente en la laptop de Cristina** y publicar una **copia estática** del catálogo y servicios en internet. La página pública no necesita conectarse a la laptop y no contiene usuarios, contraseñas, pacientes ni historial clínico.

## 1. Preparar la información que verá el cliente

Este parche incluye `public-contacto.json` con estos datos, ya listos para la web pública:

- **WhatsApp principal:** 947 418 508 (+51)
- **WhatsApp alternativo:** 985 175 684 (+51)
- **Dirección:** Jirón Cusco 1047, Huancayo 12006, Perú
- **Enlace directo de Google Maps:** el enlace oficial proporcionado por la veterinaria.

Los botones de **citas, consultas y productos** dirigen al número principal. El segundo número aparece adicionalmente en «Ubicación y contacto» y en el pie de página.

**IMPORTANTE:** si modificas en el panel privado → Administración el WhatsApp principal, la dirección o el horario, **los datos guardados en el panel tienen prioridad** para el siguiente exportado. Para modificar el WhatsApp alternativo o el enlace exacto de Google Maps, edita el archivo `public-contacto.json` con Bloc de notas. Si cambias la dirección del panel, el mapa incrustado y el enlace «Cómo llegar» se calcularán usando esa nueva dirección.

**Horario:** todavía no se incluyó para no presentar un horario no confirmado. Configúralo desde Administración cuando Cristina lo confirme.

También revisar desde Administración las redes sociales, los productos publicados, fotos y precios de ejemplo antes de publicar.

## 2. Exportar el sitio (Node.js 22.12 o superior)

Primero copia **todos los archivos de este parche** dentro de `Sumi_Vet_Connect_Fullstack_01` (incluida la carpeta `scripts`) y acepta reemplazar los archivos del parche anterior. No se borran ni reemplazan bases de datos. Puedes hacer doble clic en `EXPORTAR_PAGINA_PUBLICA.cmd` para crear una versión de revisión. También puedes abrir una terminal en la carpeta `Sumi_Vet_Connect_Fullstack_01` y ejecutar:

```powershell
node scripts/export-public.mjs
```

Se creará una carpeta `public-dist/` que puedes previsualizar abriendo `index.html` en el navegador. Contiene `index.html`, `style.css`, `public.js`, imágenes públicas, `robots.txt`. No subir otras carpetas.

**Antes de hacer visible la web en Google**, revisarla completamente y regenerar una versión apta para indexación mediante PowerShell:

```powershell
$env:SUMI_PUBLIC_READY='1'
node scripts/export-public.mjs
Remove-Item Env:SUMI_PUBLIC_READY
```

**No utilizar `SUMI_PUBLIC_READY=1` todavía**: falta la aprobación final de Cristina, confirmar el horario y verificar los datos/precios/stock. Que un buscador pueda indexar la web no significa que Google la mostrará inmediatamente.

## 3. Publicar

Subir **solo el contenido de** `public-dist/` a un alojamiento web estático (p. ej. Cloudflare Pages o Netlify); asociar el dominio de la veterinaria y comprobar HTTPS. Ningún archivo dentro de `data/`, `respaldo_sumi_vet/`, `server/`, `.env` o `scripts/` debe subirse al alojamiento público.

Google puede descubrir/indexar el sitio cuando esté publicado y sea rastreable; no es instantáneo. Para facilitarlo, añadir el dominio a Google Search Console, verificar su propiedad y solicitar indexación.

## 4. Actualizar catálogo

Los productos, precios y servicios **no se sincronizan automáticamente** con internet, porque Cristina trabajará únicamente en la laptop. Cuando Cristina modifique inventario o fotos, ejecutar otra vez `node scripts/export-public.mjs` (con el mismo valor de `SUMI_PUBLIC_READY` si ya está aprobado) y publicar el contenido actualizado de `public-dist/`.

## 5. Importante

- El botón «Solicitar cita» de la web pública abre WhatsApp. No crea directamente una cita en la base de datos local.
- TikTok intenta mostrar el perfil mediante un bloque oficial, pero la visibilidad y actualización en la página dependen de las políticas de TikTok, cookies, red y navegador. Siempre hay enlace al perfil.
- No publicar la API local ni cambiar `HOST=127.0.0.1` para permitir conexiones externas.
- Mantener las copias de seguridad de la base de datos y de `data/uploads/` fuera de la carpeta pública.
- Este exportador conserva el diseño visual de la web local actual; requiere revisión visual final en móvil y escritorio antes de publicarse.

## 6. Comprobaciones de esta revisión (v0.1.4)

- Enlace de Maps abre la ficha exacta facilitada por la veterinaria.
- El mapa se incrusta buscando la dirección pública; requiere conexión a internet.
- Ambos WhatsApp usan enlaces `wa.me` sin intermediarios ni API privada.
- Los iconos SVG se incluyen en el HTML exportado para que también se vean cuando abres el archivo localmente.
- Los enlaces de cita crean un mensaje listo para enviar por el cliente; no reservan una cita automáticamente.
- La revisión lleva `noindex,nofollow` y `robots.txt` con `Disallow: /`.

**Aviso de entrega:** Publicar la web por primera vez requiere configurar GitHub Pages una sola vez; instalar el programa no hace visible el sitio en Internet.
