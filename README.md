# Vibe Arcade - Stepik × Selectel

Учебный проект курса [Vibe-coding на Stepik](https://stepik.org/a/214391): сайт с двумя браузерными играми (2048 и Flappy Server) на чистом HTML/JS. Код живёт здесь, а каждый push в `main` сам выкатывается на облачный сервер Selectel через GitHub Actions.

Схема простая:

```
git push → GitHub Actions → SSH на сервер → deploy.sh → docker compose up --build → сайт обновлён
```

## Что в репозитории

| Файл | Зачем |
|---|---|
| `public/` | сам сайт: главная, `2048.html`, `flappy.html` |
| `Dockerfile`, `nginx.conf` | упаковка сайта в контейнер с nginx |
| `docker-compose.yml` | запуск контейнера на 80 порту с автоперезапуском |
| `deploy.sh` | подтянуть свежий `main` и пересобрать контейнер |
| `cloud-init.yaml` | автонастройка нового сервера (поле **User data**) |
| `.github/workflows/deploy.yml` | автодеплой по каждому push |

## Запуск локально

```bash
cd public && python3 -m http.server 8000
# или как на сервере:
docker compose up --build
```

## Деплой на облачный сервер Selectel

**1. SSH-ключ.** На своём компьютере:

```bash
ssh-keygen -t ed25519 -f ~/.ssh/selectel_arcade -N ""
cat ~/.ssh/selectel_arcade.pub   # публичный, пойдёт в панель Selectel
```

**2. Сервер.** В [my.selectel.ru](https://my.selectel.ru) → Продукты → Облачные серверы → Создать сервер:

- Источник: Ubuntu 24.04 LTS
- Конфигурация: линейка Standard Line, фиксированная, 1 vCPU / 1-2 ГБ RAM (для статики с запасом)
- Диск: сетевой, 10-15 ГБ
- Интернет: публичный IP
- Доступ: SSH-ключ из шага 1
- Автоматизация → User data: содержимое `cloud-init.yaml`

Через 2-3 минуты после создания сайт открывается по `http://<IP сервера>`.

**3. Автодеплой.** В репозитории: Settings → Secrets and variables → Actions → New repository secret:

| Секрет | Значение |
|---|---|
| `SERVER_HOST` | публичный IP сервера |
| `SERVER_USER` | `root` |
| `SSH_PRIVATE_KEY` | содержимое `~/.ssh/selectel_arcade` (приватный ключ целиком) |

Дальше любой push в `main` выкатывается сам. В футере сайта видно хеш коммита и время последнего деплоя.

## Как задеплоить свой проект по этой же схеме

Меняешь `public/` на свой сайт, а если это не статика (Node, Python, бот) - переписываешь `Dockerfile` под свой стек и порт в `docker-compose.yml`. Остальная цепочка (cloud-init, `deploy.sh`, Actions) остаётся как есть, поправь только ссылку на репозиторий в `cloud-init.yaml`.
