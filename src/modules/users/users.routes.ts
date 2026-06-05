import { Router } from 'express';

import { asyncHandler } from '@/middlewares/asyncHandler';
import { validate } from '@/middlewares/validate';

import { usersController } from './users.controller';
import { createUserSchema, getUserByIdSchema, listUsersSchema } from './users.validation';

export const usersRoutes = Router();

usersRoutes.post('/', validate(createUserSchema), asyncHandler(usersController.create));
usersRoutes.get('/', validate(listUsersSchema), asyncHandler(usersController.list));
usersRoutes.get('/:id', validate(getUserByIdSchema), asyncHandler(usersController.findById));
