// Script para crear usuarios seed via Admin API (requiere service_role key)
// Uso: node backend/recreate_users.js
// Luego: supabase db query --file supabase/seed.sql --linked
const https = require('https');
const PROJECT = 'nvzaykkcnhyyxqxzryhg';
const KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im52emF5a2tjbmh5eXhxeHpyeWhnIiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc3OTk5NTEyMiwiZXhwIjoyMDk1NTcxMTIyfQ.h7PJMkrS8Ym7-XCopwi0kOSRdj6w13dd8U2GatYxyD0';
const ANON = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im52emF5a2tjbmh5eXhxeHpyeWhnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzk5OTUxMjIsImV4cCI6MjA5NTU3MTEyMn0.4L_zTZswWIpRL0BqfWjpW2KjhaPF35aCde6zYm5rSrk';

const USERS = [
  { id: 'bbbbbbbb-0001-0001-0001-000000000001', email: 'admin@fieldiq.pe', name: 'Carlos Mendoza', role: 'admin' },
  { id: 'bbbbbbbb-0001-0001-0001-000000000002', email: 'jessica.quispe@fieldiq.pe', name: 'Jessica Quispe Huanca', role: 'asesor' },
  { id: 'bbbbbbbb-0001-0001-0001-000000000003', email: 'mario.ccanto@fieldiq.pe', name: 'Mario Ccanto Paucar', role: 'asesor' },
  { id: 'bbbbbbbb-0001-0001-0001-000000000004', email: 'lucia.palomino@fieldiq.pe', name: 'Lucía Palomino Ríos', role: 'asesor' },
  { id: 'bbbbbbbb-0001-0001-0001-000000000005', email: 'david.asto@fieldiq.pe', name: 'David Asto Huamán', role: 'asesor' },
  { id: 'cccccccc-0001-0001-0001-000000000001', email: 'rosa.condori@gmail.com', name: 'Rosa Condori Mamani', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000002', email: 'juan.huanca@gmail.com', name: 'Juan Huanca Quispe', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000003', email: 'maria.paucar@gmail.com', name: 'María Paucar Flores', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000004', email: 'pedro.asto@gmail.com', name: 'Pedro Asto Ccanto', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000005', email: 'luz.ccari@gmail.com', name: 'Luz Ccari Huamán', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000006', email: 'efrain.ramos@gmail.com', name: 'Efraín Ramos Taipe', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000007', email: 'flora.ayala@gmail.com', name: 'Flora Ayala Lazo', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000008', email: 'clemente.yali@gmail.com', name: 'Clemente Yali Quispe', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000009', email: 'elvira.sulca@gmail.com', name: 'Elvira Sulca Condezo', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000010', email: 'wilmer.ore@gmail.com', name: 'Wilmer Ore Cuadros', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000011', email: 'nelly.zuniga@gmail.com', name: 'Nelly Zuñiga Pozo', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000012', email: 'santos.meza@gmail.com', name: 'Santos Meza Palian', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000013', email: 'olinda.taipe@gmail.com', name: 'Olinda Taipe Cóndor', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000014', email: 'teofilo.ccente@gmail.com', name: 'Teófilo Ccente Huayta', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000015', email: 'maxima.rojas@gmail.com', name: 'Máxima Rojas Tello', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000016', email: 'victor.huari@gmail.com', name: 'Víctor Huari Limaylla', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000017', email: 'gladys.pumacayo@gmail.com', name: 'Gladys Pumacayo Soto', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000018', email: 'cirilo.chavez@gmail.com', name: 'Cirilo Chávez Pariona', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000019', email: 'hermelinda.llanos@gmail.com', name: 'Hermelinda Llanos Matos', role: 'cliente' },
  { id: 'cccccccc-0001-0001-0001-000000000020', email: 'agustin.salcedo@gmail.com', name: 'Agustín Salcedo Hinostroza', role: 'cliente' },
];

function api(method, path, body) {
  return new Promise((resolve, reject) => {
    const opts = { hostname: `${PROJECT}.supabase.co`, path, method,
      headers: { 'Content-Type': 'application/json', 'apikey': KEY, 'Authorization': `Bearer ${KEY}` } };
    const req = https.request(opts, (res) => {
      let data = '';
      res.on('data', (chunk) => data += chunk);
      res.on('end', () => { try { resolve(JSON.parse(data)); } catch { resolve(data); } });
    });
    req.on('error', reject);
    if (body) req.write(JSON.stringify(body));
    req.end();
  });
}

async function main() {
  let ok = 0, fail = 0;
  for (const u of USERS) {
    const r = await api('POST', '/auth/v1/admin/users', {
      id: u.id, email: u.email, password: '202610', email_confirm: true,
      user_metadata: { full_name: u.name, role: u.role, email_verified: true },
    });
    if (r.id === u.id) { ok++; console.log(`✅ ${u.email}`); }
    else { fail++; console.log(`❌ ${u.email}: ${JSON.stringify(r).substring(0,100)}`); }
  }
  console.log(`\n${ok}/${ok+fail} created`);
}
main().catch(console.error);
