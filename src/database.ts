import { Pool } from 'pg';

let pool: Pool;

export const connectDB = async () => {
  try {
    pool = new Pool({
      host: process.env.DB_HOST || 'localhost',
      port: parseInt(process.env.DB_PORT || '5432'),
      user: process.env.DB_USER || 'postgres',
      password: process.env.DB_PASSWORD || 'postgres',
      database: process.env.DB_NAME || 'test',
    });

    // Intentamos una query simple para verificar conexión
    await pool.query('SELECT NOW()');

    console.log(`✅ PostgreSQL Conectado a la DB: ${process.env.DB_NAME}`);
  } catch (error) {
    console.error('❌ Error conectando a PostgreSQL:', error);
    process.exit(1);
  }
};

// Exportamos el pool para usarlo en el resto de la app (ej: repositorios)
export const getPool = () => pool;