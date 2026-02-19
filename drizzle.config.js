const { drizzle } = require("drizzle-orm/node-postgres");
const { Client } = require("pg");
const schema = require("./schema.js");

const client = new Client({
  host: "127.0.0.1",
  port: 5432,
  user: "nodejs_course_admin",
  password: "my_password",
  database: "nodejs_course_database",
});

let db;

async function getDb() {
  if (!db) {
    await client.connect();
    db = drizzle(client, { schema });
  }
  return db;
}

module.exports = { getDb };