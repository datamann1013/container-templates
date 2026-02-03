# Vue TypeScript + Vite

Full Vue 3 development environment with TypeScript, Pinia-ready setup.

## What's Included

- Node.js 20 LTS
- TypeScript (global)
- ESLint (global)
- Prettier (global)

## VS Code Extensions

- Volar (Vue Language Features)
- ESLint
- Prettier
- Tailwind CSS IntelliSense

## Usage

### New Project with Full Features

```bash
npm create vue@latest my-app
# Select: TypeScript, JSX, Vue Router, Pinia, ESLint, Prettier
cd my-app
npm install
npm run dev
```

### Project Structure

```
my-app/
├── src/
│   ├── components/
│   ├── composables/
│   ├── stores/          # Pinia stores
│   ├── views/
│   ├── router/
│   ├── App.vue
│   └── main.ts
├── index.html
├── package.json
├── tsconfig.json
└── vite.config.ts
```

### Adding Pinia Store

```typescript
// src/stores/counter.ts
import { defineStore } from 'pinia'

export const useCounterStore = defineStore('counter', {
  state: () => ({ count: 0 }),
  actions: {
    increment() {
      this.count++
    }
  }
})
```

## With Tailwind CSS

```bash
npm install -D tailwindcss postcss autoprefixer
npx tailwindcss init -p
```
