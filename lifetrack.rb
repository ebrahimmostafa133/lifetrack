require_relative 'event'
require_relative 'event_router'
require_relative 'console_handler'
require_relative 'file_handler'
require_relative 'stats_handler'
require_relative 'slack_handler'

# This is the only file that knows which concrete outputs exist. Wiring lives
# here on purpose — the router stays ignorant of every name below.
router = EventRouter.new
router.register(ConsoleHandler.new)
router.register(FileHandler.new('lifetrack.log'))
router.register(StatsHandler.new)
router.register(SlackHandler.new)

MENU = {
  '1' => ['work',     'Log a work session'],
  '2' => ['study',    'Log a study session'],
  '3' => ['exercise', 'Log an exercise session'],
  '4' => ['meal',     'Log a meal'],
}.freeze

def ask(label)
  print "#{label}: "
  gets&.chomp
end

loop do
  puts
  puts "=== LifeTrack ==="
  MENU.each { |key, (_, label)| puts "#{key}. #{label}" }
  puts "5. Exit"
  puts

  choice = ask("Choose an option")
  break if choice.nil? || choice == '5'

  entry = MENU[choice]
  unless entry
    puts "Unknown option — pick 1-5."
    next
  end

  category    = entry.first
  description = ask("Description")
  duration    = ask("Duration (minutes)").to_i

  puts
  router.dispatch(Event.new(category, description, duration))
  puts "✓ Event logged."
end
