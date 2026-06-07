import type { RequestHandler } from 'express';

import { authService } from './auth.service';
import { app } from '@/app';
import { AppError } from '@/utils/appError';

export const authController = {
  login: (async (req, res) => {
    const user = await authService.login(req.body);

    req.session.user = user;

    res.json({
      success: true,
      data: { user }
    });
  }) satisfies RequestHandler,

  logout: ((req, res, next) => {
    req.session.destroy((err) => {
      if (err) {
        next(AppError.badRequest('Could not logout'));
        return;
      }

      res.clearCookie('connect.sid');

      res.json({
        success: true,
        message: 'Logged out successfully'
      });
    });
  }) satisfies RequestHandler
};
