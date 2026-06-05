import { migrate } from 'drizzle-orm/node-postgres/migrator';

import { db, pool } from '@/database/client';
import { logger } from '@/lib/logger';

const runMigrations = async () => {
  try {
    logger.info('Running database migrations');
    await migrate(db, { migrationsFolder: 'drizzle' });
    logger.info('Database migrations completed');
  } catch (error) {
    logger.error({ err: error }, 'Database migration failed');
    process.exitCode = 1;
  } finally {
    await pool.end();
  }
};

void runMigrations();
