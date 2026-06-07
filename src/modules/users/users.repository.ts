import { eq } from 'drizzle-orm';

import { db } from '@/database/client';
import { roles, userRoles, users } from '@/database/schema';
import type { createUserInput, updateUserInput } from './users.types';
// import { NewUser } from '../../database/schema/tables';

const publicUserColumns = {
  id: users.id,
  name: users.name,
  email: users.email,
  telefone: users.telefone,
  createdAt: users.createdAt,
  updatedAt: users.updatedAt
};

export type PublicUser = typeof publicUserColumns;

type JoinedUser = {
  roles: typeof roles.$inferSelect | null;
  user_roles: typeof userRoles.$inferSelect | null;
  users: typeof users.$inferSelect;
};

const toUserWithRole = (user: JoinedUser) => {
  const { passwordHash: _passwordHash, ...publicUser } = user.users;

  return {
    ...publicUser,
    role: user.roles
      ? {
          id: user.roles.id,
          codigo: user.roles.codigo,
          nome: user.roles.nome,
          descricao: user.roles.descricao,
          estado: user.roles.estado
        }
      : null
  };
};

const toUserWithPassword = (user: JoinedUser) => {
  return {
    ...toUserWithRole(user),
    passwordHash: user.users.passwordHash
  };
};

export const usersRepository = {
  async createUserWithRole(data: createUserInput) {
    const result = await db.transaction(async (tx) => {
      const [newUser] = await tx
        .insert(users)
        .values({
          name: data.name,
          email: data.email,
          passwordHash: data.passwordHash,
          telefone: data.telefone
        })
        .returning(publicUserColumns);

      const [role] = await tx
        .insert(userRoles)
        .values({
          userId: newUser.id,
          roleId: data.roleId
        })
        .returning();

      return {
        ...newUser,
        role
      };
    });

    return result;
  },

  async findById(id: string) {
    const [user] = await db
      .select()
      .from(users)
      .leftJoin(userRoles, eq(userRoles.userId, users.id))
      .leftJoin(roles, eq(roles.id, userRoles.roleId))
      .where(eq(users.id, id))
      .limit(1);

    return user ? toUserWithRole(user) : null;
  },

  async findByIdWithPassword(id: string) {
    const [user] = await db
      .select()
      .from(users)
      .leftJoin(userRoles, eq(userRoles.userId, users.id))
      .leftJoin(roles, eq(roles.id, userRoles.roleId))
      .where(eq(users.id, id))
      .limit(1);

    return user ? toUserWithPassword(user) : null;
  },

  async findByEmail(email: string) {
    const [user] = await db
      .select(publicUserColumns)
      .from(users)
      .leftJoin(userRoles, eq(userRoles.userId, users.id))
      .leftJoin(roles, eq(roles.id, userRoles.roleId))
      .where(eq(users.email, email))
      .limit(1);
    return user ?? null;
  },

  async findByEmailWithPassword(email: string) {
    const [user] = await db
      .select()
      .from(users)
      .leftJoin(userRoles, eq(userRoles.userId, users.id))
      .leftJoin(roles, eq(roles.id, userRoles.roleId))
      .where(eq(users.email, email))
      .limit(1);

    return user ? toUserWithPassword(user) : null;
  },

  async findRoleById(roleId: string) {
    const [role] = await db
      .select({ id: roles.id })
      .from(roles)
      .where(eq(roles.id, roleId))
      .limit(1);

    return role ?? null;
  },

  async updateById(id: string, data: updateUserInput) {
    const [user] = await db
      .update(users)
      .set(data)
      .where(eq(users.id, id))
      .returning(publicUserColumns);
    return user;
  },

  async deactivateById(id: string): Promise<void> {
    await db
      .update(users)
      .set({
        estado: 'inactivo'
      })
      .where(eq(users.id, id));
  },

  async updatePasswordById(id: string, passwordHash: string) {
    const [user] = await db
      .update(users)
      .set({
        passwordHash: passwordHash
      })
      .where(eq(users.id, id))
      .returning(publicUserColumns);

    return user;
  },

  async list(_options: { limit: number; offset: number }) {}
};
