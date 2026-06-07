import cors from 'cors';
import express from 'express';
import helmet from 'helmet';
import morgan from 'morgan';
import cookieParser from 'cookie-parser';
import session from 'express-session';

import { corsOptions } from '@/config/cors';
import { env } from '@/config/env';
import { requestLogger } from '@/lib/requestLogger';
import { authRoutes } from '@/modules/auth/auth.routes';
import { usersRoutes } from '@/modules/users/users.routes';
import { errorHandler } from '@/middlewares/errorHandler';
import { notFoundHandler } from '@/middlewares/notFound';
import { redis } from '@/redis/connection';
import {RedisStore} from 'connect-redis';



(async () => {
  await redis.connect();
})();


const redisStore = new RedisStore({
  client: redis,
  prefix: 'sess:'
});



export const app = express();

app.set('trust proxy', env.TRUST_PROXY);

app.use(requestLogger);
app.use(helmet());
app.use(cors(corsOptions));
app.use(express.json({ limit: '1mb' }));
app.use(express.urlencoded({ extended: true }));
app.use(cookieParser());

app.use(session({
  store: redisStore,
  secret: env.SESSION_SECRET,
  resave: false,
  saveUninitialized: false,
  cookie: {
    httpOnly: true, // can not be accessed by js, only can be accessed by http
    maxAge: 1000 * 60 * 24,
    secure: false //false -> http, true -> https
  }
}))

if (env.IS_DEVELOPMENT) {
  app.use(morgan('dev'));
}

app.get('/health', (_req, res) => {
  res.json({
    success: true,
    data: {
      status: 'ok',
      uptime: process.uptime()
    }
  });
});

app.use('/api/auth', authRoutes);
app.use('/api/users', usersRoutes);

app.use(notFoundHandler);
app.use(errorHandler);
