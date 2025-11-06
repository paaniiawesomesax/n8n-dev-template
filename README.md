# n8n Development Template

A ready-to-use development environment for n8n workflow JavaScript code.

## What's Included

- ✅ TypeScript type checking for n8n globals
- ✅ ESLint configuration for n8n environment
- ✅ VS Code/Cursor editor integration
- ✅ All n8n global variables (`$input`, `$json`, etc.) properly typed

## Usage

### Option 1: Use as GitHub Template
1. Click "Use this template" button on GitHub
2. Create your new repository
3. Clone it: `git clone <your-new-repo-url>`
4. Run: `npm install`
5. Start coding!

### Option 2: Manual Setup
1. Run the included `setup-n8n-dev.sh` script in any project directory
2. Reload your editor
3. Start coding!

## Quick Test

Create a test file:

// test.js
const items = $input.all();
const firstItem = items[0];
const data = firstItem.json;

console.log(data);You should see autocomplete for `$input` and no errors!

## NPM Scripts

- `npm run lint` - Check for linting errors
- `npm run lint:fix` - Auto-fix linting errors
- `npm run type-check` - Check TypeScript types
- `npm run check` - Run both lint and type-check

## Files Included

- `package.json` - Dev dependencies
- `tsconfig.json` - TypeScript configuration
- `n8n-globals.d.ts` - n8n type definitions
- `.eslintrc.json` - ESLint rules
- `.vscode/settings.json` - Editor configuration
- `.gitignore` - Standard ignores
- `setup-n8n-dev.sh` - Portable setup script

## Requirements

- Node.js 16+
- npm or yarn

## License

MIT
