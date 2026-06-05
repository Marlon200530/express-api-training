import { usersRepository } from '@/modules/users/users.repository';

export const authRepository = {
  findUserByEmail(email: string) {
    return usersRepository.findByEmailWithPassword(email);
  }
};
