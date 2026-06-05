import { Router } from 'express';

import { asyncHandler } from '@/middlewares/asyncHandler';
import { validate } from '@/middlewares/validate';

import { authController } from './auth.controller';
import { loginSchema } from './auth.validation';

export const authRoutes = Router();

authRoutes.post('/login', validate(loginSchema), asyncHandler(authController.login));
authRoutes.post('/logout', authController.logout);
