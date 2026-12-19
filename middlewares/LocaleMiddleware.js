import { Locale } from 'dframework';

export default class LocaleMiddleware {
  async resolve(req, next) {
    const requested = req.query?.lang || req.query?.locale;
    const supported = Config.get('app.locales', ['en', 'ja']);
    if (requested && supported.includes(requested)) {
      await Locale.set(requested, true);
    }
    return next();
  }
}