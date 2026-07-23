# Setup Supabase — Lista Secreta Facundo

Correos de aviso:
- vicentesanmartin.fre@gmail.com
- gabrielasandovalarce@gmail.com

## A) Crear base de datos (5 minutos)

1. Entra a https://supabase.com y crea una cuenta/proyecto (gratis).
2. En el proyecto ve a **SQL Editor** → **New query**.
3. Abre el archivo `supabase-setup.sql`, cópialo completo y ejecuta **Run**.
4. Ve a **Project Settings → API**:
   - Project URL
   - `anon` `public` key
5. Abre `config.js` y pega:
   - `supabaseUrl`
   - `supabaseAnonKey`

## B) Aviso por correo con Formspree.io (recomendado)

1. Entra a https://formspree.io y crea una cuenta gratis.
2. Crea un **New Form**.
3. Como correo principal de destino pon:
   - **vicentesanmartin.fre@gmail.com**
4. En la configuración del form (Notifications / Email / CC) agrega también:
   - **gabrielasandovalarce@gmail.com**
5. Copia el endpoint del form. Se ve así:
   - `https://formspree.io/f/xxxxxx`
6. Pégalo en `config.js` → `formspreeEndpoint`.

Con eso, cada reserva:
- se guarda en Supabase (para todos),
- marca el regalo como reservado,
- manda correo de aviso a ambos mails vía Formspree.

> Tip: en el plan gratis de Formspree hay un límite mensual de envíos. Para un baby shower alcanza sobrado.


## C) Publicar para WhatsApp

Sube en la misma carpeta:
- Baby-Shower-Facundo.html
- Lista-Secreta-Facundo.html
- config.js

a un hosting gratis (Netlify Drop / Cloudflare Pages / Vercel).

Luego el botón de la invitación abrirá la lista secreta.

## D) Cómo se usa

1. Invitado abre lista
2. Toca **Reservar**
3. Nombre + correo
4. Confirmar
5. Ustedes reciben el mail y en Supabase Table Editor ven `gifts` / `gift_reservations`
