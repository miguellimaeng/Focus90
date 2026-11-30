# Focus90 AI — Neon Premium 3.0 RC1

Versão pessoal para uso pelo navegador. 16 módulos de produtividade, planejamento, prioridades, Kanban, cronograma, agenda, FocusTime, hábitos, mentor local e indicadores.

## Publicação
Repositório conectado ao Vercel. O `index.html` é a aplicação estática. `config.js` contém configurações públicas do cliente (como o OAuth Google), nunca senhas.

## Armazenamento atual
Sem Supabase configurado, os dados são salvos no armazenamento **local do navegador**; não sincronizam entre dispositivos. Antes de trocar de navegador, limpar dados ou atualizar, exporte um backup pelo app. Não existe conta de usuário neste modo.

## Nuvem opcional (ainda não ativada)
1. Crie um projeto Supabase próprio e execute `supabase-schema.sql` no SQL Editor.
2. Em Authentication, desative inscrições públicas e crie/convide apenas sua conta.
3. Insira em `config.js` somente `supabaseUrl` e a chave **publicável/anon**, preservando `googleClientId`.
4. Nunca publique `service_role`, `sb_secret_...`, senhas ou tokens pessoais.
5. Teste login, envio do backup à nuvem, restauração, logout e isolamento dos dados.
6. O fluxo atual de nuvem é **backup manual**, não sincronização automática. Não use dois dispositivos editando simultaneamente.

## Restrições
- A integração da IA generativa continua suspensa; o mentor local segue disponível.
- O OAuth Google depende de origens autorizadas e permissões corretas.
- Nenhuma autenticação individual protege atualmente a página web pública; o banco terá controle de acesso quando configurado.
- A interface e o uso real em celular/tablet exigem homologação no navegador.
