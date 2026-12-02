# Perene & Travessia

Site estático da Perene & Travessia, migrado do snapshot do projeto Lovable **Perene Travessia Journey** (17/11/2026).

## Estrutura

- `index.html`: página institucional.
- `autoavaliacao.html`: autoavaliação executada no navegador; as respostas não são enviadas.
- `diagnostico.html`: formulário de solicitação de diagnóstico.
- `assets/`: fotos e vídeo usados na página.
- `supabase/migrations/`: esquema e políticas do formulário.

## Supabase

O site usa o projeto Supabase Perene. `config.js` contém somente a URL do projeto e uma chave publishable, pública por natureza. Não coloque service-role keys ou outros segredos no repositório.

O formulário grava solicitações em `public.diagnostic_leads`. A tabela tem RLS habilitado e permite apenas INSERT anônimo, com consentimento. Não concede leitura, edição ou exclusão ao público.

## Vercel

Site estático sem build ou dependências:

- Framework preset: **Other**
- Build command: vazio
- Output directory: raiz do repositório
- Production domain: `perenetravessia.com.br`


## Publicação

A branch `main` é a fonte do projeto conectado à Vercel. Atualizações nela acionam deploys automáticos.
