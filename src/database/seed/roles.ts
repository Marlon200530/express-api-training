import { db } from '@/database/client';
import { roles } from '@/database/schema/tables';

export async function seedRoles() {
 await db.insert(roles).values([
    {
      codigo: 'administrador',
      nome: 'Adminstrador',
      estado: 'activa',

    },
    {
      codigo: 'secreataria',
      nome: 'Secretaria',
      estado: 'activa',

    },

    {
      codigo: 'professor',
      nome: 'Professor',
      estado: 'activa',
    },
  ]).onConflictDoNothing();


}
