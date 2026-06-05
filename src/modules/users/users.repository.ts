import { eq } from 'drizzle-orm';

import { db } from '@/database/client';
import { users } from '@/database/schema';
import type { NewUser } from '@/database/schema';

const publicUserColumns = {
  id: users.id,
  name: users.name,
  email: users.email,
  createdAt: users.createdAt,
  updatedAt: users.updatedAt
};

export type PublicUser = typeof publicUserColumns;

export const usersRepository = {
  async create(data: NewUser) {
    const [user] = await db.insert(users).values(data).returning(publicUserColumns);
    return user;
  },

  async findById(id: string) {
    const [user] = await db.select(publicUserColumns).from(users).where(eq(users.id, id)).limit(1);
    return user ?? null;
  },

  async findByEmail(email: string) {
    const [user] = await db
      .select(publicUserColumns)
      .from(users)
      .where(eq(users.email, email))
      .limit(1);
    return user ?? null;
  },

  async findByEmailWithPassword(email: string) {
    const [user] = await db
      .select({
        ...publicUserColumns,
        passwordHash: users.passwordHash
      })
      .from(users)
      .where(eq(users.email, email))
      .limit(1);

    return user ?? null;
  },

  async list(options: { limit: number; offset: number }) {
    return db.select(publicUserColumns).from(users).limit(options.limit).offset(options.offset);
  }
};
