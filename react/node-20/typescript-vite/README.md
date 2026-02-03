# React TypeScript + Vite

Full React development environment with TypeScript, ESLint, and Prettier.

## What's Included

- Node.js 20 LTS
- TypeScript (global)
- ESLint (global)
- Prettier (global)

## VS Code Extensions

- ESLint
- Prettier
- ES7+ React Snippets
- Tailwind CSS IntelliSense

## Usage

### New Project

```bash
npm create vite@latest my-app -- --template react-ts
cd my-app
npm install
npm run dev
```

### With Tailwind CSS

```bash
npm create vite@latest my-app -- --template react-ts
cd my-app
npm install
npm install -D tailwindcss postcss autoprefixer
npx tailwindcss init -p
```

### Project Structure

```
my-app/
├── src/
│   ├── components/
│   ├── hooks/
│   ├── pages/
│   ├── App.tsx
│   └── main.tsx
├── index.html
├── package.json
├── tsconfig.json
└── vite.config.ts
```

## Recommended ESLint Config

```json
{
  "extends": [
    "eslint:recommended",
    "plugin:@typescript-eslint/recommended",
    "plugin:react-hooks/recommended"
  ]
}
```
