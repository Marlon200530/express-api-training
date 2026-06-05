import type { RequestHandler } from 'express';
import type { z } from 'zod';

export const validate =
  (schema: z.ZodTypeAny): RequestHandler =>
    (req, _res, next) => {
      try {
        const parsed = schema.parse({
          body: req.body,
          params: req.params,
          query: req.query
        }) as {
          body?: unknown;
          params?: unknown;
          query?: unknown;
        };

        req.body = parsed.body ?? req.body;
        req.params = (parsed.params ?? req.params) as typeof req.params;
        req.query = (parsed.query ?? req.query) as typeof req.query;

        next();
      } catch (error) {
        next(error);
      }
    };
