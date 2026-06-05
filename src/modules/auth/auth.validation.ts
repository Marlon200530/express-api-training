import { z } from 'zod';

export const loginSchema = z.object({
  body: z.object({
    email: z.string().trim().email().max(255).toLowerCase(),
    password: z.string().min(1).max(128)
  })
});
