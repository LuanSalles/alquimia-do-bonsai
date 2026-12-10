# Alquimia do Bonsai — contexto de manutenção

## Ponto de partida

- O checkout local do site é a pasta `preview-site` dentro de `Documents/Codex/2026-07-09/que`. As pastas irmãs incluem cópias de trabalho e backups históricos. Use o remoto para confirmar o checkout antes de editar.
- [Repositório GitHub](https://github.com/LuanSalles/alquimia-do-bonsai) na branch `main`. O projeto Vercel `alquimiadobonsai` publica [www.alquimiadobonsai.com](https://www.alquimiadobonsai.com/). O domínio sem `www` redireciona para o canônico.
- Site estático em HTML, CSS e JavaScript. `assets/app.js` concentra idioma, rotas, catálogo, vídeos e painel. `vercel.json` controla rotas e headers. Confira o [README](README.md) e o [manual do painel](CATALOGO-ADMIN.md) antes de alterar a operação.

## Fluxos em produção

- PT/EN atende Brasil e público de língua inglesa. Catálogo de bonsais e pré-bonsais, com fotos, valores por mercado, filtros, detalhes e consulta pelo WhatsApp.
- Livro, escola, cursos, mentorias, guias, vídeos do YouTube, contatos e redes sociais têm caminhos próprios no site. O painel edita itens do catálogo e links de vídeos.
- Supabase `alquimia-do-bonsai` mantém Auth, `admin_profiles`, `catalog_items`, `youtube_videos` e o bucket `catalog-images`. RLS controla leitura pública e escrita administrativa. `/admin` usa autenticação e exclusão de indexação. Preserve mídia, registros, credenciais e regras por mercado.

## Última conferência — 10/12/2026

- Antes desta manutenção, checkout limpo, GitHub `main` e deploy de produção `READY` coincidiam em `774f439`. Os commits recentes já registravam ajuste da área de vídeos, CTA na home, isolamento de indexação do painel e configuração de iframe do portfólio.
- A Vercel retornou HTTP 200 em `/shop`, `/videos` e `/admin`. O Supabase respondeu como saudável. A leitura anônima retornou 2 itens PT e 7 EN.
- A migração `remove_unrestricted_public_video_read` retirou uma política antiga de leitura irrestrita de vídeos. A política canônica permite vídeos ativos ao público e acesso integral aos administradores. A checagem após a migração retornou 4 vídeos pela leitura anônima.
- Os dois últimos turnos da conversa anterior falharam por limite de contexto. O login e a gravação autenticada seguem sem validação nesta retomada. Para conferências futuras, use os metadados ao vivo do GitHub, da Vercel e do Supabase.
