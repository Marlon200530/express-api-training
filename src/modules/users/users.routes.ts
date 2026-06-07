import { Router } from 'express';

import { asyncHandler } from '@/middlewares/asyncHandler';
import { validateBody, validateParams, validateQuery } from '@/middlewares/validate';

import { usersController } from './users.controller';
import {
  createUserBodySchema,
  getUserByIdParamsSchema,
  listUsersQuerySchema,
  updateUserBodySchema,
  updateUserPasswordBodySchema
} from './users.validation';

export const usersRoutes = Router();

usersRoutes.post('/', validateBody(createUserBodySchema), asyncHandler(usersController.create));
usersRoutes.get('/', validateQuery(listUsersQuerySchema), asyncHandler(usersController.list));
usersRoutes.get('/:id', validateParams(getUserByIdParamsSchema), asyncHandler(usersController.findById));
usersRoutes.patch('/:id', validateParams(getUserByIdParamsSchema), validateBody(updateUserBodySchema), asyncHandler(usersController.update))
usersRoutes.patch('/:id/change-password', validateParams(getUserByIdParamsSchema), validateBody(updateUserPasswordBodySchema), asyncHandler(usersController.updatePassword))
usersRoutes.delete('/:id', validateParams(getUserByIdParamsSchema), asyncHandler(usersController.deactivate));

