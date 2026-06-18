# The single contract every output must honour. The router only ever talks to
# this — never to a concrete output. Any subclass that forgets to implement
# #handle blows up loudly the first time it is dispatched to, instead of
# silently doing nothing.
class Handler
  def handle(event)
    raise NotImplementedError, "#{self.class} must implement #handle(event)"
  end
end
