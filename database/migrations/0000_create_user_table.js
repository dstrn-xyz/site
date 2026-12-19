export async function up() {
  await Schema.create('users', table => {
    table.increments();
    table.string('email').notNullable().unique();
    table.string('password').notNullable(); // auto hashed
    table.timestamps();
  });
}

export async function down() { await Schema.dropIfExists('users'); }