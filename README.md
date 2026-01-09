# Docker Rsync com Cron

Contêiner Docker baseado em Alpine Linux com rsync e cronjob funcional.

## Estrutura

- **Dockerfile**: Imagem Alpine com rsync e dcron (cron do Alpine)
- **docker-compose.yml**: Configuração para executar o container
- **crontab**: Arquivo com as tarefas agendadas (exemplo incluído)

## Como usar

### 1. Editar o crontab

Edite o arquivo `crontab` para definir suas tarefas. Exemplo:

```cron
# Executar rsync todos os dias às 2h da manhã
0 2 * * * rsync -av /source/ /destination/ >> /var/log/cron.log 2>&1

# Executar a cada 5 minutos (para testes)
*/5 * * * * rsync -av /source/ /destination/ >> /var/log/cron.log 2>&1
```

### 2. Ajustar volumes no docker-compose.yml

Edite os volumes no `docker-compose.yml` para mapear seus diretórios:

```yaml
volumes:
  - /caminho/local/origem:/source
  - /caminho/local/destino:/destination
```

### 3. Descomentar a linha do crontab no Dockerfile

No Dockerfile, descomente a linha:

```dockerfile
COPY crontab /etc/crontabs/root
```

### 4. Build e execução

```bash
# Build da imagem
docker-compose build

# Executar o container
docker-compose up -d

# Ver logs do cron
docker-compose logs -f

# Ou acessar o container
docker exec -it rsync-cron sh
```

## Verificar se o cron está funcionando

```bash
# Entrar no container
docker exec -it rsync-cron sh

# Ver logs do cron
tail -f /var/log/cron.log

# Listar tarefas agendadas
crontab -l

# Verificar se o crond está rodando
ps aux | grep crond
```

## Formato do Crontab

```
* * * * * comando
│ │ │ │ │
│ │ │ │ └── Dia da semana (0-7, 0 e 7 = Domingo)
│ │ │ └──── Mês (1-12)
│ │ └────── Dia do mês (1-31)
│ └──────── Hora (0-23)
└────────── Minuto (0-59)
```

## Exemplos de agendamento

- `0 2 * * *` - Todo dia às 2h
- `*/5 * * * *` - A cada 5 minutos
- `0 */6 * * *` - A cada 6 horas
- `0 0 * * 0` - Todo domingo à meia-noite
- `30 3 * * 1-5` - Segunda a sexta às 3h30
