export async function up() {
  await Schema.create('doc_pages', table => {
    table.increments();
    table.string('title').notNullable();
    table.string('section').nullable();
    table.string('locale').defaultTo('en').notNullable();
    table.text('markdown').notNullable();
    table.string('version').notNullable();
    table.timestamps();
  });
}

export async function down() { await Schema.dropIfExists('doc_pages'); }