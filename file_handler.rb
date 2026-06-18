require_relative 'handler'

# Appends each event as a line to a log file. Knows nothing about the console
# or the stats summary — give it a path and it just keeps appending.
class FileHandler < Handler
  def initialize(path)
    @path = path
  end

  def handle(event)
    stamp = event.logged_at.strftime('%Y-%m-%d %H:%M')
    File.open(@path, 'a') do |file|
      file.puts "[#{stamp}] #{event.category.upcase} — #{event.description} (#{event.duration_minutes} min)"
    end
  end
end
