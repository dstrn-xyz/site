import { Locale } from 'dframework';

export default class LocaleController {
  async set(req) {
    const locale = req.params?.locale;
    const supported = Config.get('app.locales', ['en', 'ja']);
    if (supported.includes(locale)) {
      await Locale.set(locale);
    }
    return back();
  }
}