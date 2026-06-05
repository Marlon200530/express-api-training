import { app } from '@/app';
import { env } from '@/config/env';
import { pool } from '@/database/client';
import { logger } from '@/lib/logger';

const server = app.listen(env.PORT, () => {
  logger.info({ port: env.PORT, environment: env.NODE_ENV }, 'Server started');
});

const shutdown = async (signal: string) => {
  logger.warn({ signal }, 'Shutting down server');

  server.close(async () => {
    await pool.end();
    logger.info('Server shutdown complete');
    process.exit(0);
  });
};

process.on('SIGTERM', () => {
  void shutdown('SIGTERM');
});

process.on('SIGINT', () => {
  void shutdown('SIGINT');
});

process.on('unhandledRejection', (reason) => {
  logger.error({ reason }, 'Unhandled promise rejection');
});

process.on('uncaughtException', (error) => {
  logger.fatal({ err: error }, 'Uncaught exception');
  process.exit(1);
});
