import { createApp } from './app.js';
// import { envs } from '@/config/envs'; // Cuando tengas config

const app = createApp();
const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
  console.log(`🚀 Server running on http://localhost:${PORT}`);
});