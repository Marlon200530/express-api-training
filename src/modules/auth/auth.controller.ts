import type { RequestHandler } from 'express';

import { authService } from './auth.service';

export const authController = {
  login: (async (req, res) => {
    const user = await authService.login(req.body);

    res.json({
      success: true,
      data: { user }
    });
  }) satisfies RequestHandler,

  logout: ((_req, res) => {
    res.json({
      success: true,
      message: 'Logged out successfully'
    });
  }) satisfies RequestHandler
};
