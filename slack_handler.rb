require_relative 'handler'

# Bonus output added by the Architect's Test. Adding Slack support meant writing
# THIS file and adding one register() line in the entry point — the router, the
# Handler contract, and every other output stayed untouched. That is Open/Closed.
#
# Set SLACK_WEBHOOK_URL to post for real; otherwise it prints what it would send
# so the pipeline is demonstrable without a live workspace.
class SlackHandler < Handler
  def initialize(webhook_url = ENV['SLACK_WEBHOOK_URL'])
    @webhook_url = webhook_url
  end

  def handle(event)
    text = ":memo: #{event.category.upcase} — #{event.description} (#{event.duration_minutes} min)"

    if @webhook_url.nil? || @webhook_url.empty?
      puts "  (slack) would post: #{text}"
      return
    end

    require 'net/http'
    require 'json'
    uri = URI(@webhook_url)
    Net::HTTP.post(uri, { text: text }.to_json, 'Content-Type' => 'application/json')
  end
end
