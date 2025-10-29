# Ambiente n8n com Docker Compose

Este repositório provisiona um ambiente completo para executar o [n8n](https://n8n.io) com suporte a modo fila (queue mode), persistência em PostgreSQL, cache em Redis e exposição via Ngrok.

## Serviços
- **n8n-editor**: instância principal do n8n, acessível em `http://localhost:5678`.
- **n8n-worker**: worker dedicado para processar execuções em modo fila.
- **postgres**: base de dados `pgvector` utilizada pelo n8n para persistir dados.
- **redis**: fila de mensagens utilizada pelo `BullMQ` do n8n.
- **ngrok**: túnel seguro para expor o editor n8n na internet.

## Pré-requisitos
- [Docker Desktop](https://www.docker.com/products/docker-desktop) ou Docker Engine 24+.
- Docker Compose v2 (já incluso no Docker Desktop recente).

## Configuração
1. **Variáveis de ambiente**  
   - Duplique o arquivo `.env` para `.env.local` (ou ajuste o `.env` existente) e atualize:
     - `N8N_ENCRYPTION_KEY`: gere uma chave forte e exclusiva.
     - Credenciais do PostgreSQL (`DB_POSTGRESDB_*`).
     - Dados do Redis (`QUEUE_BULL_REDIS_*`).
     - Configurações do Ngrok (`NGROK_AUTHTOKEN`, `NGROK_DOMAIN`, `WEBHOOK_URL`).
   - Mantenha esses arquivos fora do controle de versão (já coberto pelo `.gitignore`).

2. **Volumes persistentes**  
   As pastas `n8n-data/`, `postgres-data/` e `redis-data/` armazenam dados que sobrevivem aos recreates dos containers. Não as remova a menos que queira resetar o ambiente.

## Execução
```bash
docker compose up -d
```

- A primeira execução pode demorar enquanto as imagens são baixadas ou construídas.
- Acesse o editor em `http://localhost:5678`.
- Para acompanhar os logs:
  ```bash
  docker compose logs -f n8n-editor
  ```

## Comandos úteis
- Atualizar containers após alterar o `Dockerfile`:
  ```bash
  docker compose build --no-cache
  docker compose up -d
  ```
- Parar os serviços:
  ```bash
  docker compose down
  ```
- Parar e remover volumes (perde os dados):
  ```bash
  docker compose down -v
  ```

## Segurança
- Gere valores próprios para as variáveis sensíveis antes de publicar o projeto.
- Revogue ou substitua rapidamente tokens expostos.
- Limite o acesso ao túnel Ngrok conforme necessário.
