# A single logged life event. Pure data: it carries the facts and nothing else.
# It does not know how it gets printed, written to a file, or counted — that is
# every output's own job. Keeping it dumb is what lets outputs stay swappable.
class Event
  attr_reader :category, :description, :duration_minutes, :logged_at

  def initialize(category, description, duration_minutes, logged_at = Time.now)
    @category         = category
    @description      = description
    @duration_minutes = duration_minutes
    @logged_at        = logged_at
  end
end
