## Execute no terminal para criar o projeto base

# 1. Criar projeto Next.js
npx create-next-app@latest bid --typescript --tailwind --eslint --app --src-dir --import-alias "@/*"

cd bid

# 2. Instalar dependências
npm install @supabase/supabase-js @supabase/ssr
npm install lucide-react clsx tailwind-merge
npm install @radix-ui/react-dialog @radix-ui/react-select @radix-ui/react-tabs
npm install date-fns
npm install zustand

# 3. Criar arquivo de variáveis de ambiente
cat > .env.local << 'EOF'
NEXT_PUBLIC_SUPABASE_URL=https://glybcgawwsmztrkrnajx.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImdseWJjZ2F3d3NtenRya3JuYWp4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODAyNTczOTQsImV4cCI6MjA5NTgzMzM5NH0.Q9VvOOkgoOSYRVkvlxZikSEHG2ZSSx2s9Z_1XqZQ57Q
SUPABASE_SERVICE_ROLE_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImdseWJjZ2F3d3NtenRya3JuYWp4Iiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc4MDI1NzM5NCwiZXhwIjoyMDk1ODMzMzk0fQ.ZBytLXqjHCSMWHApd5t-Jeo061ItuYGypVWNy562sRA
EOF

# 4. Criar estrutura de pastas
mkdir -p src/lib/supabase
mkdir -p src/hooks
mkdir -p src/components/ui
mkdir -p src/components/layout
mkdir -p src/components/imoveis
mkdir -p src/components/matches
mkdir -p src/components/crm
mkdir -p src/components/chat
mkdir -p src/components/erp
mkdir -p src/app/\(auth\)/login
mkdir -p src/app/\(auth\)/cadastro
mkdir -p src/app/\(dashboard\)/dashboard
mkdir -p src/app/\(dashboard\)/imoveis
mkdir -p src/app/\(dashboard\)/solicitacoes
mkdir -p src/app/\(dashboard\)/matches
mkdir -p src/app/\(dashboard\)/crm
mkdir -p src/app/\(dashboard\)/chat
mkdir -p src/app/\(dashboard\)/hub
mkdir -p src/app/\(dashboard\)/site
mkdir -p src/app/\(dashboard\)/avaliacoes
mkdir -p src/app/\(dashboard\)/plano
mkdir -p src/app/\(dashboard\)/erp
mkdir -p src/app/admin
mkdir -p src/app/corretor/\[slug\]
mkdir -p src/app/auth/callback

# 5. Rodar o projeto
npm run dev
# Acesse http://localhost:3000
