# Focus90 AI — Neon Premium Personal Edition 3.0

Data do fechamento técnico: 2026-12-02.

## Links
- App: https://miguellimaengfocus90-five.vercel.app/
- Código: https://github.com/miguellimaeng/Focus90
- Projeto Supabase: dwzsrtqhjlzvkgygenks

## Escopo preservado
16 módulos aprovados: Início; Visão 360º; Objetivos; Execução; Prioridades; Kanban; Cronograma; Agenda 360º; Planejar agenda; FocusTime; Produtividade; Controle de escopo; Hábitos; Mentor; Evolução; Diário de bordo.

Identidade visual Neon Premium, sem gamificação. Mentor generativo pago continua desativado; modo local permanece disponível.

## Validações comprovadas
- Vercel: produção READY no commit 980a2c69673958f9e96bf91e4ea4716e94398711.
- GitHub main: HTML e configuração publicados, login obrigatório habilitado.
- Supabase: tabela focus90_snapshots com RLS e regras por usuário.
- Login pessoal e primeiro envio: comprovados na aplicação.
- Em 2026-12-02 a última gravação consultada era 2026-11-30T20:13:22.973Z, com 3 objetivos e 3 tarefas no snapshot.
- Usuário relatou funcionamento satisfatório no celular.
- Tratamento de comparação de cópias iguais e texto de estado corrigidos.

## Limitações conhecidas (não confundir com homologação concluída)
- A leitura em outro dispositivo e a sincronização bidirecional de uma tarefa criada no celular/PC não foram comprovadas por teste controlado e consulta posterior ao banco.
- A rotina usa snapshots completos, não mesclagem de alterações simultâneas. Se duas cópias divergirem, escolha conscientemente a versão correta e faça backup antes de substituir.
- A sessão é preservada na mesma aba; em nova aba/dispositivo pode pedir autenticação e seleção de cópia.
- Dados guardados no localStorage não estão criptografados. Use dispositivos pessoais e evite dados profissionais sigilosos.
- A interface pede login, mas o HTML é público. O acesso aos dados remotos depende das políticas RLS do Supabase.
- O alerta de segurança do Supabase 'Leaked Password Protection Disabled' ainda requer configuração na área de Authentication (se suportada no plano).
- Integração Outlook/Teams via importação de arquivo, não sincronização nativa em tempo real.
- IA generativa remunerada permanece suspensa.
- Os testes de regressão visual e automação end-to-end em navegador real não foram executados por esta integração.

## Uso seguro
1. Entre no aplicativo e verifique se a conta mostra 'Sincronizado'.
2. Se existir diferença entre cópias, faça backup antes de escolher.
3. Exporte periodicamente um backup separado.
4. Antes de trabalhar em outro dispositivo, confirme que o primeiro terminou de sincronizar.
5. Consulte as configurações de segurança do Supabase e proteja a conta com senha exclusiva.

## Critérios de encerramento de homologação integral
- Criar tarefa de teste no dispositivo A, confirmar nova atualização em focus90_snapshots.
- Entrar no dispositivo B, recuperar a cópia da nuvem e confirmar a tarefa.
- Modificar a tarefa no B, confirmar nova atualização em focus90_snapshots.
- Recuperar no A e conferir ausência de perdas ou duplicações.
- Testar logout/relogin, restauração de sessão e tela móvel.
- Verificar restauração por backup exportado.

Status: **versão pessoal publicada e utilizável, com homologação integrada ainda parcial**.
