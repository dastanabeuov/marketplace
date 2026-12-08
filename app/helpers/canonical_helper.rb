# Тег <link rel="canonical">. Заменяет гем canonical-rails (не поддерживает Rails 8.1),
# поведение сохранено таким же, как было с прежней конфигурацией гема.
module CanonicalHelper
  CANONICAL_BASE_URL = "https://relicom-parts.kz".freeze
  # Слэш в конце — только для коллекций.
  CANONICAL_COLLECTION_ACTIONS = %w[index].freeze
  # Все параметры отбрасываются, кроме page — страницы пагинации (kaminari)
  # ссылаются canonical сами на себя.
  CANONICAL_ALLOWED_PARAMS = %w[page].freeze

  def canonical_tag
    tag.link(rel: "canonical", href: canonical_href)
  end

  def canonical_href
    path = request.path == "/" ? "" : request.path.sub(/\.\w{3,4}\z/, "")
    slash = "/" if CANONICAL_COLLECTION_ACTIONS.include?(params[:action].to_s)
    query = params.to_unsafe_h.slice(*CANONICAL_ALLOWED_PARAMS).compact_blank
    query_string = "?#{query.to_query}" if query.present?

    "#{CANONICAL_BASE_URL}#{path}#{slash}#{query_string}"
  end
end
