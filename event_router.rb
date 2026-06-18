# The Observer hub. Holds a list of handlers and fans every dispatched event
# out to all of them at once. It depends only on the Handler abstraction — grep
# this file for any concrete output name and you will find zero. That is what
# makes adding a new output a one-file change.
class EventRouter
  def initialize
    @handlers = []
  end

  def register(handler)
    @handlers << handler
    self
  end

  def dispatch(event)
    @handlers.each { |handler| handler.handle(event) }
  end
end
