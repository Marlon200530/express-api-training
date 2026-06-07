import type { RequestHandler } from 'express';

import { usersService } from './users.service';
import type { ListUsersQuery } from './users.validation';

export const usersController = {
  create: (async (req, res) => {
    const user = await usersService.create(req.body);

    res.status(201).json({
      success: true,
      data: { user }
    });
  }) satisfies RequestHandler,

  findById: (async (req, res) => {
    const { id } = req.params as { id: string };
    const user = await usersService.findById(id);

    res.json({
      success: true,
      data: { user }
    });
  }) satisfies RequestHandler,


  update: (async (req, res) => {
      const {id} = req.params as {id: string};

      const user = await usersService.updateById(id, req.body);

      res.status(200).json({
        success: true,
        data: {user}
      });
      
  }) satisfies RequestHandler,

  updatePassword: (async (req, res) => {
    const {id} = req.params as {id: string};

    const user = await usersService.updatePasswordById(id, req.body);

    res.status(200).json({
      success: true,
      data: {user}
    });

  }) satisfies RequestHandler,


  deactivate: (async (req, res) => {
    const { id } = req.params as { id: string };
    await usersService.deactivateById(id);

    res.status(204).send();
  }) satisfies RequestHandler,

  list: (async (_req, res) => {
    const query = res.locals.query as ListUsersQuery;
    const users = await usersService.list(query);

    res.json({
      success: true,
      data: { users }
    });
  }) satisfies RequestHandler
};
