import { env } from '@/config/env';
import { logger } from '@/lib/logger';
import { createClient } from 'redis';

export const redis = createClient({
  socket: {
    host: env.REDIS_HOST,
    port: env.REDIS_PORT
  }
});

redis.on('connect', () => {
  logger.info('Redis conectando');
});

redis.on('ready', () => {
  logger.info('Redis conectado com sucesso');
});

redis.on('error', (error) => {
  logger.error(error, 'Algo ocorreu mal');
});


export async function connectRedis() {
    await redis.connect();
}
