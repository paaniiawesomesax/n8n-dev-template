#!/bin/bash

# setup-n8n-dev.sh - Portable n8n development environment setup
# Usage: ./setup-n8n-dev.sh

echo "Setting up n8n development environment..."

# Create .vscode directory
mkdir -p .vscode

# Create package.json
cat > package.json << 'EOF'
{
  "name": "n8n-project",
  "version": "1.0.0",
  "description": "n8n workflow development project",
  "main": "index.js",
  "scripts": {
    "lint": "eslint .",
    "lint:fix": "eslint . --fix",
    "type-check": "tsc --noEmit",
    "check": "npm run lint && npm run type-check"
  },
  "keywords": ["n8n"],
  "author": "",
  "license": "MIT",
  "devDependencies": {
    "@typescript-eslint/eslint-plugin": "^8.45.0",
    "@typescript-eslint/parser": "^8.45.0",
    "n8n-workflow": "^1.111.0",
    "typescript": "^5.9.3"
  }
}
EOF

# Create tsconfig.json
cat > tsconfig.json << 'EOF'
{
  "compilerOptions": {
    "target": "ES2022",
    "module": "commonjs",
    "lib": ["ES2022"],
    "allowJs": true,
    "checkJs": false,
    "noEmit": true,
    "esModuleInterop": true,
    "skipLibCheck": true,
    "moduleResolution": "node"
  },
  "include": ["**/*.js"],
  "exclude": ["node_modules"]
}
EOF

# Create n8n-globals.d.ts
cat > n8n-globals.d.ts << 'EOF'
// n8n-globals.d.ts
import { INodeExecutionData } from 'n8n-workflow';

declare global {
  const $input: {
    all: () => INodeExecutionData[];
    first: () => INodeExecutionData | undefined;
    last: () => INodeExecutionData | undefined;
    item: INodeExecutionData;
  };
  const $json: Record<string, unknown>;
  const $node: Record<string, unknown>;
  const $workflow: Record<string, unknown>;
  const $execution: Record<string, unknown>;
  const $items: INodeExecutionData[];
  const $item: (index: number) => INodeExecutionData;
  const $binary: Record<string, unknown>;
  const $position: number;
  const $thisItem: INodeExecutionData;
  const $thisItemIndex: number;
  const $now: Date;
  const $today: Date;
  const $jmespath: (data: unknown, query: string) => unknown;
}

export {};
EOF

# Create .eslintrc.json
cat > .eslintrc.json << 'EOF'
{
  "env": {
    "es2022": true,
    "node": true
  },
  "extends": [
    "eslint:recommended"
  ],
  "parserOptions": {
    "ecmaVersion": 2022,
    "sourceType": "script"
  },
  "globals": {
    "$input": "readonly",
    "$json": "readonly",
    "$node": "readonly",
    "$workflow": "readonly",
    "$execution": "readonly",
    "$items": "readonly",
    "$item": "readonly",
    "$binary": "readonly",
    "$position": "readonly",
    "$thisItem": "readonly",
    "$thisItemIndex": "readonly",
    "$now": "readonly",
    "$today": "readonly",
    "$jmespath": "readonly"
  },
  "rules": {
    "no-undef": "error"
  }
}
EOF

# Create .gitignore
cat > .gitignore << 'EOF'
# Logs
logs
*.log
npm-debug.log*
yarn-debug.log*
yarn-error.log*
dev-debug.log

# Dependency directories
node_modules/

# Environment variables
.env

# Editor directories and files
.idea
.vscode
*.suo
*.ntvs*
*.njsproj
*.sln
*.sw?

# OS specific
.DS_Store
EOF

# Create .vscode/settings.json
cat > .vscode/settings.json << 'EOF'
{
  "typescript.tsdk": "node_modules/typescript/lib",
  "eslint.enable": true,
  "eslint.validate": ["javascript", "typescript"],
  "javascript.validate.enable": true,
  "typescript.validate.enable": true,
  "js/ts.implicitProjectConfig.checkJs": true,
  "js/ts.implicitProjectConfig.strictNullChecks": true,
  "js/ts.implicitProjectConfig.strictFunctionTypes": true
}
EOF

echo "✅ Config files created!"
echo "📦 Installing dependencies..."

# Install dependencies
npm install

echo "✨ Setup complete!"
echo ""
echo "Next steps:"
echo "  1. Reload your editor window (Cmd+Shift+P → 'Developer: Reload Window')"
echo "  2. Create a .js file and start coding with n8n autocomplete!"