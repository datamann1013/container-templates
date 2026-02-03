# React Node 20 Barebones

Minimal Node.js 20 environment for React development.

## What's Included

- Node.js 20 LTS
- npm (latest)
- yarn

## VS Code Extensions

- ESLint
- Prettier
- ES7+ React Snippets

## Ports

- **5173**: Vite dev server
- **3000**: Create React App dev server

## Usage

### Create New Vite Project

```bash
npm create vite@latest my-app -- --template react
cd my-app
npm install
npm run dev
```

### Create React App

```bash
npx create-react-app my-app
cd my-app
npm start
```

### Existing Project

```bash
npm install
npm run dev  # or npm start
```
