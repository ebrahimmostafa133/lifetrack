require_relative 'handler'

# Third output: a running summary of the session. It accumulates on every event
# like any other handler, but it prints exactly once — automatically, on exit.
# The menu loop never calls print_summary; at_exit owns that trigger, so the
# summary fires whether the user picks Exit or hits Ctrl-D.
class StatsHandler < Handler
  def initialize
    @count   = 0
    @per_cat = Hash.new(0)
    @minutes = Hash.new(0)
    at_exit { print_summary }
  end

  def handle(event)
    @count += 1
    @per_cat[event.category] += 1
    @minutes[event.category] += event.duration_minutes
  end

  private

  def print_summary
    return if @count.zero?

    puts
    puts "=== Session Summary ==="
    puts "Events logged: #{@count}"
    @per_cat.each do |category, n|
      puts "  #{category.upcase.ljust(9)} #{n} event(s), #{@minutes[category]} min"
    end
    puts "Total time: #{@minutes.values.sum} min"
  end
end
