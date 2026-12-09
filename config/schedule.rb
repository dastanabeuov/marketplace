# Расписание фоновых задач (gem whenever).
#
# На проде crontab собирается из этого файла при сборке образа
# (`bundle exec whenever > config/crontab` в Dockerfile) и исполняется
# supercronic, который bin/docker-entrypoint запускает рядом с веб-сервером.
# Обычный cron в контейнере не работает: он требует root, а контейнер идёт
# от пользователя rails. supercronic передаёт задачам окружение контейнера
# (RAILS_MASTER_KEY и пр.) и не запускает задачу повторно, пока не закончилась
# предыдущая.
#
# Проверить, что получится:  bundle exec whenever

set :output, "/rails/log/whenever.log"
set :environment, "production"
set :chronic_options, hours24: true

# Без login-шелла: `bash -l` перечитывает /etc/profile и сбрасывает PATH и
# переменные окружения контейнера.
set :job_template, "/bin/bash -c ':job'"

# Время в расписании — алматинское, как config.time_zone приложения,
# а не UTC контейнера.
env :CRON_TZ, "Asia/Almaty"

every 1.day, at: "4:00" do
  rake "parse:daily_brands"
end

# Пересобираем карту сайта после парсинга — парсер добавляет
# новые компании и продукты, они должны попасть в sitemap.
every 1.day, at: "5:00" do
  rake "sitemap:refresh:no_ping"
end

# Solid Queue хранит выполненные задачи (preserve_finished_jobs) — их надо
# чистить самим, иначе база очереди растёт до заполнения диска
# (2026-11-24 она заняла 21 GB и положила продакшн).
# Удаляются выполненные задачи старше clear_finished_jobs_after (1 день).
every :hour, at: 12 do
  runner "SolidQueue::Job.clear_finished_in_batches(sleep_between_batches: 0.3)"
end
