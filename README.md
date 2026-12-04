# WebDropDead
Accessible via: http://cis3260.socs.uoguelph.ca:36115/ with VPN
## Setup

```bash
git clone <repo-url> WebDropDead
cd WebDropDead
bundle config set --local path 'vendor/bundle'
bundle install
bin/rails db:prepare
```

## Run

```bash
bin/rails server -p 33000 -b 0.0.0.0 # foreground, Ctrl+C to stop
bin/rails server -d -p 33000 -b 0.0.0.0 # background
kill $(cat tmp/pids/server.pid) # stop the background server
```

## Pages

| Page | Path |
|---|---|
| Sign-In / Sign-Up | `/` |
| User Page | `/users/:id` |
| Play Game | `/play` |
| Game History | `/history` |

The game logic is in `app/models/drop_dead/`.
