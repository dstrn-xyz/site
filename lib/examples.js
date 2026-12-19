import parser from './parser.js';

const CODE_EXAMPLES = {
  route: parser.highlight(`Route.get('/dashboard', 'DashboardController@dashboard');
Route.get('/user/:id', 'app.UserController@user')
  .name('app.user.profile');

Route.post('/register', 'auth.AuthController@register')
  .middleware(authRateLimiter);`, 'js'),
  controller: parser.highlight(`export default class DashboardController {
  async dashboard() {
    const data = await Auth.user().getData();
    return render('dashboard', { data });
  }
}`, 'js'),
  orm: parser.highlight(`import { Model } from 'dframework';

export default class User extends Model {
  //
}`, 'js'),
  storage: parser.highlight(`import { Storage } from 'dframework';

export default class UserController {
  async store(req) {
    const image = req.files.image[0];
    const path = await Storage.disk('public').put('user_assets/' + Auth.user().id + '/' + image.originalFilename, image);
    return json({ success: true, path });
  }
}`, 'js'),
  view: parser.highlight(`@extends('layouts.app')

@section('content')
  <h1>welcome {{ Auth.user().name }}</h1>
@endsection`, 'html'),
  reactivity: parser.highlight(`<button d-wire="counter:increment">+1</button>`, 'html') + '<br>' + parser.highlight(`Socket.on('counter:increment', async (req) => {
  const count = await Counter.increment();
  return render('partials.counter', { count });
});`, 'js'),
  batcher: parser.highlight(`for (const id of userIds) {
  await User.find(id);
}`, 'js'),
  dx_line1: parser.highlightRaw(`export default class UsersController {`, 'js'),
  dx_line2: parser.highlightRaw(`  async show(req) {`, 'js'),
  dx_line3: parser.highlightRaw(`    const user = await User.find(req.params.id);`, 'js'),
  dx_line4_bad: parser.highlightRaw(`    if (user.is_verified) {`, 'js').replace('is_verified', '<span class="dx-wavy-err">is_verified</span>'),
  dx_line4_good: parser.highlightRaw(`    if (user.email_verified_at) {`, 'js').replace('email_verified_at', '<span class="text-green bold">email_verified_at</span>'),
  dx_line5: parser.highlightRaw(`      return render('users.show', { user });`, 'js'),
  dx_line6: parser.highlightRaw(`    } else {`, 'js'),
  dx_line7: parser.highlightRaw(`      return render('users.not_found');`, 'js'),
  dx_line8: parser.highlightRaw(`    }`, 'js'),
  dx_line9: parser.highlightRaw(`  }`, 'js'),
  dx_line10: parser.highlightRaw(`};`, 'js'),
  agent_route: parser.highlightRaw(`Route.get('/profile/:id', 'ProfileController@show');`, 'js'),
  agent_controller: parser.highlightRaw(`export default class ProfileController {
  async show(req) {
    const user = await User.with('profile').find(req.params.id);
    return render('profile', { user });
  }
}`, 'js'),
  agent_view: parser.highlightRaw(`<h1>{{ user.name }}</h1>
@if(user.profile)
  <p>{{ user.profile.bio }}</p>
@endif`, 'html').replace(/(@if|@endif)/g, '<span class="hljs-keyword">$1</span>')
};

export default CODE_EXAMPLES;