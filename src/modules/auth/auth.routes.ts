import { Router } from 'express';

import { asyncHandler } from '@/middlewares/asyncHandler';
import { validateBody } from '@/middlewares/validate';

import { authController } from './auth.controller';
import { loginBodySchema } from './auth.validation';

export const authRoutes = Router();

authRoutes.post('/login', validateBody(loginBodySchema), asyncHandler(authController.login));
authRoutes.post('/logout', authController.logout);
