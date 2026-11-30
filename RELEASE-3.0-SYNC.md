# Focus90 AI — Neon Premium Personal Edition (sincronização preparada)

A atualização inclui uma tela de login do Focus90 no tema aprovado, backup manual e rotina de sincronização automática de snapshots com verificação de conflitos.

## Ativação obrigatória
1. Crie um projeto em https://supabase.com/dashboard.
2. Em Authentication, desative o cadastro público e crie/convide somente sua conta.
3. Execute o arquivo `supabase-schema.sql` no SQL Editor.
4. Copie `supabaseUrl` e `supabaseAnonKey` ou `supabasePublishableKey` para `config.js`, mantendo o `googleClientId` atual. **Não insira senhas, service_role ou sb_secret no repositório público.**
5. Após a publicação, entre no Focus90 e escolha **Usar dados deste dispositivo** ou **Usar dados da nuvem** em Evolução > Conta e sincronização.
6. Teste em dois dispositivos, incluindo um conflito de edição e uma restauração.

## Limites e precauções
- Sem Supabase configurado, o aplicativo continua em modo local. Login/sincronização não estão ativos.
- O sincronismo é de *snapshot completo*, não mesclagem de tarefas. Conflitos exigem escolha explícita.
- Dados locais continuam no armazenamento do navegador e **não são criptografados**. Evite uso em computadores compartilhados e informações corporativas sem autorização.
- A página HTML é pública; um bloqueio de interface não é segurança de banco de dados. A segurança remota depende do Auth e das políticas RLS.
- O login requer usuário criado no Supabase; não há cadastro público no app.
- Tokens da sessão ficam em memória; recarregar a página requer novo login.
- A IA paga permanece suspensa. Outlook/Teams continuam via importação ICS/CSV.
- Homologação em navegador real e teste contra Supabase real ainda são pendentes.
