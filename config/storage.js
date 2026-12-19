import { Env } from 'dframework';

export default {
  disks: {
    local: {
      root: Env.value('STORAGE_ROOT', './storage/local'),
    },
    public: {
      root: Env.value('STORAGE_PUBLIC', './storage/public'),
    },
    secure: {
      root: './storage/secure',
      encryptionKey: Env.value('APP_KEY'),
    },
  },
};