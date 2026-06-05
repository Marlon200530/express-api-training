import { logger } from '@/lib/logger';
import { seedPermissions } from './permissions';
import { seedRoles } from './roles';


async function seed() {
  try {
    await Promise.all([
      seedPermissions(),
      seedRoles(),
    ]);

    logger.info('As permissões e roles foram inseridas com sucesso');
  } catch (err) {
    logger.error(err, 'Algo ocorreu mal ao fazer o seed');
  }
}

seed();
