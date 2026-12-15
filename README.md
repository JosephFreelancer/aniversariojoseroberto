# Aniversário do José — publicação

O site usa GitHub Pages para hospedagem e Supabase para armazenar as confirmações.

## Configuração obrigatória do Supabase

1. Crie um projeto no Supabase.
2. Em Authentication > Users, crie o usuário administrador com e-mail e senha fortes.
3. Copie o UUID desse usuário.
4. Abra `supabase-schema.sql`, substitua `COLE_O_UUID_DO_ADMIN` pelo UUID e execute o SQL Editor do Supabase.
5. Em Project Settings > API, copie Project URL e a chave `anon`/`publishable`. Nunca use `service_role` no navegador.
6. Em `index.html`, substitua `COLE_A_URL_DO_SEU_PROJETO` e `COLE_SUA_CHAVE_PUBLICA_ANON` pelos valores copiados.
7. Em Authentication > URL Configuration, adicione a URL do GitHub Pages como Site URL e Redirect URL.
8. Habilite Realtime para `public.rsvps` em Database > Publications, se necessário.

## Publicar no GitHub Pages

Envie `index.html` para a raiz de um repositório GitHub e ative Settings > Pages > Deploy from a branch > `main` > `/ (root)`.

## Segurança

A senha administrativa não fica no HTML. O login é feito pelo Supabase Auth e o acesso às respostas é controlado por Row Level Security (RLS). A chave pública do Supabase é própria para uso no navegador; a proteção depende das políticas RLS deste projeto. Nunca publique a chave `service_role`.
