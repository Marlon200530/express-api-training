import z from 'zod';

export const createRoleBodySchema = z.object({
    codigo: z.string().min(5).max(30),
    nome: z.string().min(5).max(30),
    descricao: z.string().min(10).max(255)
});

export const getRoleByIdParamsSchema = z.object({
    id: z.string().uuid()
});

