require_relative 'handler'

# Prints the event to the terminal. One job, no file I/O, no counting.
class ConsoleHandler < Handler
  def handle(event)
    stamp = event.logged_at.strftime('%Y-%m-%d %H:%M')
    puts "[#{stamp}] #{event.category.upcase} — #{event.description} (#{event.duration_minutes} min)"
  end
end
