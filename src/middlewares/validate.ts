import type { RequestHandler } from 'express';
import type { z } from 'zod';

export const validateBody =
  (schema: z.ZodTypeAny): RequestHandler =>
  (req, _res, next) => {
    try {
      req.body = schema.parse(req.body);
      next();
    } catch (error) {
      next(error);
    }
  };

export const validateParams =
  (schema: z.ZodTypeAny): RequestHandler =>
  (req, _res, next) => {
    try {
      req.params = schema.parse(req.params) as typeof req.params;
      next();
    } catch (error) {
      next(error);
    }
  };

export const validateQuery =
  (schema: z.ZodTypeAny): RequestHandler =>
  (req, res, next) => {
    try {
      res.locals.query = schema.parse(req.query);
      next();
    } catch (error) {
      next(error);
    }
  };
