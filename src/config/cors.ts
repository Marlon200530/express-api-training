import type { CorsOptions } from 'cors';

import { env } from '@/config/env';

export const corsOptions: CorsOptions = {
  origin(origin, callback) {
    if (!origin && env.IS_DEVELOPMENT) {
      callback(null, true);
      return;
    }

    if (origin && env.CORS_ORIGINS.includes(origin)) {
      callback(null, true);
      return;
    }

    callback(new Error('Not allowed by CORS'));
  },
  credentials: true,
  methods: ['GET', 'POST', 'PUT', 'PATCH', 'DELETE', 'OPTIONS'],
  allowedHeaders: ['Content-Type', 'Authorization']
};
