import { rolePermissions, roles } from '@/database/schema/tables';
import { createRoleInput } from './roles.types';
import { db } from '@/database/client';
import { eq } from 'drizzle-orm';

const publicRolesColumns = {
  id: roles.id,
  codigo: roles.codigo,
  nome: roles.nome,
  descricao: roles.descricao,
  createdAt: roles.createdAt
};

export const rolesRepository = {
  async create(data: createRoleInput) {
    const [role] = await db.insert(roles).values(data).returning(publicRolesColumns);

    return role ?? null;
  },

  async findById(id: string) {
    const role = await db.select(publicRolesColumns).from(roles).where(eq(roles.id, id)).limit(1);

    return role ?? null;
  },

  async findAll() {
    return await db.select(publicRolesColumns).from(roles);
  },


  async setPermissions (data: {roleId: string, permissionIds: string[]}) {
    await db.transaction(async (tx) => {
        await tx.delete(rolePermissions).where(eq(rolePermissions.roleId, data.roleId));

        if (data.permissionIds.length > 0) {
            await tx.insert(rolePermissions).values(data.permissionIds.map((permissionId) => ({
                roleId: data.roleId,
                permissionId: permissionId
            })))
        }
    })
  }
};




// {
//     roleId: "uuid-role",
//     permissionsId: ["uuid1", "uuid2"]
// }