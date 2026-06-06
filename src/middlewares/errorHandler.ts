import type { ErrorRequestHandler } from 'express';
import { ZodError } from 'zod';

import { env } from '@/config/env';
import { logger } from '@/lib/logger';
import { AppError } from '@/utils/appError';

const normalizeError = (error: unknown) => {
  if (error instanceof AppError) {
    return error;
  }

  if (error instanceof ZodError) {
    const issues = error.issues.map((issue) => ({
      path: issue.path.map(String).join('.') || 'root',
      message: issue.message,
      code: issue.code
    }));

    return AppError.badRequest('Validation failed', { issues });
  }

  return new AppError('Internal server error');
};

const buildErrorPayload = (error: unknown, normalizedError: AppError) => {
  if (env.IS_PRODUCTION) {
    return { code: normalizedError.code };
  }

  return {
    code: normalizedError.code,
    details: normalizedError.details,
    stack: error instanceof Error ? error.stack : undefined
  };
};

export const errorHandler: ErrorRequestHandler = (error, req, res, _next) => {
  const normalizedError = normalizeError(error);
  const errorPayload = buildErrorPayload(error, normalizedError);
  const request = {
    method: req.method,
    url: req.originalUrl,
    ip: req.ip
  };

  logger.error({ err: error, request }, normalizedError.message);

  const responseBody = {
    success: false,
    message: normalizedError.message,
    error: errorPayload
  };

  res.status(normalizedError.statusCode).json(responseBody);
};
