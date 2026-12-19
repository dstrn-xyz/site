/**
 * auth middleware
 */

export default class AuthMiddleware {
  async requireGuest(req, next) {
    if (Auth.check()) {
      return redirect('/'); // already logged in
    }
    return next();
  }
};