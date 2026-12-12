# Controle de opções: como colocar no ar com login

O app tem 3 arquivos:

| Arquivo | Para que serve |
|---|---|
| `index.html` | o app |
| `config.js` | o endereço e a chave do seu Supabase (login e banco de dados) |
| `supabase.sql` | cria a tabela da carteira com as regras de segurança |

Sem o `config.js` preenchido, o app funciona como antes: sem login, salvando só no navegador.

---

## 1. Supabase: login e banco de dados (grátis, cerca de 5 min)

1. Crie uma conta em https://supabase.com e clique em **New project**. Dê um nome (ex.: `opcoes`), crie uma senha do banco, escolha a região **South America (São Paulo)** e clique em **Create**.
2. No menu da esquerda, abra **SQL Editor → New query**. Cole todo o conteúdo de `supabase.sql` e clique em **Run**. Deve aparecer "Success".
3. Copie dois valores. No Supabase, a chave pública pode aparecer como **Publishable key** (projetos novos) ou **anon public** (projetos antigos):
   - clique no botão **Connect** no topo da página do projeto. Lá aparecem o **Project URL** (`https://abcd1234.supabase.co`) e a chave pública;
   - ou vá em **Project Settings** (engrenagem, embaixo à esquerda) **→ API Keys** e copie a **Publishable key**, que começa com `sb_publishable_`. O Project URL fica em **Project Settings → Data API**.
   - **Nunca** use a **Secret key** nem a **service_role**: essas são secretas.
4. Abra o `config.js` num editor de texto (o Bloco de Notas serve) e cole os dois valores entre as aspas:
   ```js
   window.CONFIG = {
     SUPABASE_URL: 'https://abcd1234.supabase.co',
     SUPABASE_ANON_KEY: 'sb_publishable_...'
   };
   ```
   A chave pública (publishable/anon) pode ficar pública: quem protege os dados são as regras do passo 2. Cada usuário só enxerga a própria carteira.

## 2. GitHub Pages: o site (grátis, cerca de 5 min)

1. Crie uma conta em https://github.com e clique em **New repository**. Nome sugerido: `opcoes`. Marque **Public** e clique em **Create repository**.
   O GitHub Pages grátis exige repositório público. Os arquivos não contêm dados seus, que ficam só no Supabase.
2. Na página do repositório, clique em **uploading an existing file**. Arraste `index.html`, `config.js` e `supabase.sql` e clique em **Commit changes**.
3. Vá em **Settings → Pages**. Em *Branch*, escolha `main` e `/ (root)` e clique em **Save**.
   Em 1 ou 2 minutos o site fica no ar em `https://SEU-USUARIO.github.io/opcoes/`.

## 3. Ligue o site ao login

No Supabase, abra **Authentication → URL Configuration**:
- **Site URL**: `https://SEU-USUARIO.github.io/opcoes/`
- **Redirect URLs**: adicione o mesmo endereço.

Isso faz os links de confirmação de e-mail e de "esqueci a senha" voltarem para o seu site.

## 4. Primeiro acesso

1. Abra o site, clique em **Criar conta** e use seu e-mail e uma senha.
2. Confirme pelo link que chega no e-mail e entre.
3. Traga seus dados:
   - **Opção A:** no app antigo (o arquivo no PC), use **Ajustes → Exportar tudo (JSON)**. No site, use **Ajustes → Importar backup**.
   - **Opção B:** em **Posições → Importar planilha**, escolha a planilha da Necton.
4. **Recomendado:** depois de criar a sua conta, desligue novos cadastros no Supabase em **Authentication → Sign In / Providers → Allow new users to sign up** (desmarcar). Assim ninguém mais consegue criar conta no seu site.

Pronto. Entre do celular ou do PC com o mesmo e-mail e senha e veja a mesma carteira.
No celular, use **Adicionar à tela inicial** no navegador para ter um ícone como se fosse um aplicativo.
