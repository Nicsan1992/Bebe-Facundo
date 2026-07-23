// =========================================================
// CONFIGURACIÓN - Lista Secreta Facundo
// 1) Crea proyecto en https://supabase.com
// 2) SQL Editor -> pega y corre supabase-setup.sql
// 3) Settings -> API -> copia URL y anon public key aquí
// 4) Correos con Formspree.io (gratis):
//    - Crea cuenta en https://formspree.io
//    - New Form -> pon como destino principal:
//      vicentesanmartin.fre@gmail.com
//    - En el form, Settings -> Notifications / CC agrega:
//      gabrielasandovalarce@gmail.com
//    - Copia el endpoint (ej: https://formspree.io/f/xxxxxx)
//      o solo el form id (xxxxxx)
// =========================================================
window.GIFTS_CONFIG = {
  supabaseUrl: "https://TU_PROJECT_REF.supabase.co",
  supabaseAnonKey: "sb_publishable_9O_V35tHASgZYCRyhSGOSw_rSEs4eIF",

  // Correos que deben enterarse de cada reserva
  notifyEmails: [
    "vicentesanmartin.fre@gmail.com",
    "gabrielasandovalarce@gmail.com"
    "nicolas@upcrop-ia.com"
  ],

  // Formspree: pega el endpoint completo o el form id
  // Ejemplos válidos:
  //   "https://formspree.io/f/xpwzgkqn"
  //   "xpwzgkqn"
  formspreeEndpoint: "https://formspree.io/f/mwvgnwpe"
};
