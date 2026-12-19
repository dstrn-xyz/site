import { Env } from 'dframework';

export default {
  name: Env.value('APP_NAME', 'dframework'),
  env: Env.value('APP_ENV', 'production'),
  debug: Env.value('APP_DEBUG', false),
  url: Env.value('APP_URL', 'http://localhost'),
  port: Env.value('APP_PORT', 8250),
  locale: Env.value('APP_LOCALE', 'en'),
  locales: ['en', 'ja'],
  key: Env.value('APP_KEY'),

  maxBodySize: Env.value('MAX_BODY_SIZE', 1),
  maxUploadSize: Env.value('MAX_UPLOAD_SIZE', 50),

  shield: Env.value('SHIELD_ENABLED', false),

  docsRepoUrl: Env.value('DOCS_REPO_URL', 'https://github.com/dstrn-xyz/docs'),

  queue: {
    maxWorkers: Env.value('QUEUE_MAX_WORKERS', 4),
  },
};