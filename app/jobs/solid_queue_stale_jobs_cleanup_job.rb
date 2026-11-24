# Удаляет из Solid Queue задачи, которые не выполнились дольше `older_than`
# (по умолчанию неделя): готовые, отложенные, заблокированные и упавшие.
# Задачи, которые прямо сейчас выполняются (claimed), не трогаем.
#
# Запускается по расписанию из config/recurring.yml.
class SolidQueueStaleJobsCleanupJob < ApplicationJob
  queue_as :background

  EXECUTION_CLASSES = [
    SolidQueue::ReadyExecution,
    SolidQueue::ScheduledExecution,
    SolidQueue::BlockedExecution,
    SolidQueue::FailedExecution,
    SolidQueue::RecurringExecution
  ].freeze

  def perform(older_than: 1.week, batch_size: 1_000)
    cutoff = older_than.ago
    deleted = 0

    loop do
      ids = stale_jobs(cutoff).limit(batch_size).pluck(:id)
      break if ids.empty?

      SolidQueue::Job.transaction do
        EXECUTION_CLASSES.each { |klass| klass.where(job_id: ids).delete_all }
        SolidQueue::Job.where(id: ids).delete_all
      end
      deleted += ids.size
    end

    Rails.logger.info("[SolidQueueStaleJobsCleanupJob] deleted #{deleted} jobs older than #{cutoff}")
    deleted
  end

  private

  # Отложенную на будущее задачу не считаем зависшей: смотрим на scheduled_at,
  # а если его нет — на created_at.
  def stale_jobs(cutoff)
    SolidQueue::Job
      .where(finished_at: nil)
      .where("COALESCE(scheduled_at, created_at) < ?", cutoff)
      .where.not(id: SolidQueue::ClaimedExecution.select(:job_id))
      .order(:id)
  end
end
