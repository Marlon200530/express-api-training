import { z } from 'zod';

export const createUserBodySchema = z.object({
  name: z.string().trim().min(3).max(120),
  email: z.string().trim().email().max(255).toLowerCase(),
  password: z.string().min(8).max(128),
  telefone: z.string().min(9).max(9).startsWith('8'),
  roleId: z.string().uuid()
});

export const updateUserBodySchema = z
  .object({
    name: z.string().trim().min(3).max(120),
    email: z.string().trim().email().max(255).toLowerCase(),
    telefone: z.string().min(9).max(9).startsWith('8')
  })
  .partial()
  .refine((data) => Object.keys(data).length > 0, {
    message: 'Informe pelo menos um campo para actualizar'
  });


export const updateUserPasswordBodySchema = z.object({
  currentPassword: z.string().min(8).max(128),
  newPassword: z.string().min(8).max(128)
});

export const getUserByIdParamsSchema = z.object({
  id: z.string().uuid()
});

export const listUsersQuerySchema = z.object({
  limit: z.coerce.number().int().min(1).max(100).default(20),
  offset: z.coerce.number().int().min(0).default(0)
});

export type ListUsersQuery = z.infer<typeof listUsersQuerySchema>;
