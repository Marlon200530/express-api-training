import type { RequestHandler } from 'express';

import { usersService } from './users.service';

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

  list: (async (req, res) => {
    const users = await usersService.list({
      limit: Number(req.query.limit),
      offset: Number(req.query.offset)
    });

    res.json({
      success: true,
      data: { users }
    });
  }) satisfies RequestHandler
};
