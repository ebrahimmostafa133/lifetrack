# LifeTrack

A small CLI for logging life events (work, study, exercise, meals). Every logged
event is fanned out to several independent outputs at once through an
**Observer + Strategy** pipeline, held together by **SOLID**.

## Run

```bash
ruby lifetrack.rb
```

Pick an option, type a description and a duration. On exit a session summary
prints automatically. Events are also appended to `lifetrack.log`.

To post to Slack for real:

```bash
SLACK_WEBHOOK_URL=https://hooks.slack.com/services/... ruby lifetrack.rb
```

Without the env var the Slack output prints the message it *would* send.

## Files

| File                 | Responsibility                                              |
| -------------------- | ----------------------------------------------------------- |
| `event.rb`           | The data a single event carries — nothing more              |
| `handler.rb`         | The one-method contract every output implements             |
| `event_router.rb`    | Observer hub — fans an event out to all registered handlers |
| `console_handler.rb` | Output: prints to the terminal                              |
| `file_handler.rb`    | Output: appends to a log file                               |
| `stats_handler.rb`   | Output: session summary, fires automatically on exit        |
| `slack_handler.rb`   | Output: Slack notification (added for the bonus)            |
| `lifetrack.rb`       | Entry point + menu + the one place outputs are wired        |

## Patterns

- **Observer** — `EventRouter#dispatch` notifies every registered handler.
- **Strategy** — each `Handler` subclass is a swappable output algorithm.

## SOLID Self-Check

- [x] **S** — Each class has one reason to change. `ConsoleHandler` has no file
  I/O; `EventRouter` has no menu logic; `Event` has no presentation.
- [x] **O** — The bonus Slack output was added by creating `slack_handler.rb`
  plus one `register()` line. The router was not opened.
- [x] **L** — Any handler can replace any other in the registered list and the
  router still works unchanged — they all answer `handle(event)`.
- [x] **I** — `Handler` has exactly one method. No output implements anything
  it does not use.
- [x] **D** — `event_router.rb` references zero concrete output names. Grep it.

```bash
grep -E 'Console|File|Stats|Slack' event_router.rb   # => no matches
```

## Bonus — The Architect's Test (answered before coding)

> **1. What would you name the new class and where would it live?**
> `SlackHandler`, in its own file `slack_handler.rb`, alongside the other outputs.

> **2. What is the one method it must implement?**
> `handle(event)` — the only thing on the `Handler` contract.

> **3. List every existing file you would open to plug it in.**
> Only `lifetrack.rb`, to add one `router.register(SlackHandler.new)` line.

> **4. If that list includes the router or the shared interface — stop.**
> It does not. The router depends on the `Handler` abstraction (Dependency
> Inversion) and is closed for modification (Open/Closed), so a new output
> never forces an edit there. Verified after implementing: the only diff to
> existing code was the single wiring line.
