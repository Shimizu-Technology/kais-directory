# Kai's Directory System

IVR phone directory for Kai's medical practice. Callers dial a Twilio number, select their preferred language, and are connected to the appropriate translator/staff member.

## How It Works

1. Caller dials the Twilio number
2. Automated voice menu: "Press 1 for English, Press 2 for Chamorro, Press 3 for Tagalog"
3. Caller presses a digit
4. System dials the configured phone number for that language group

## Local Development

```bash
export PATH="$HOME/.rbenv/shims:$PATH"
bundle install
bundle exec rails db:create db:migrate db:seed
bundle exec rails s
```

## Testing the IVR

Use [Twilio's TwiML Bin](https://console.twilio.com/us1/develop/twiml-bins) or ngrok to expose localhost:
```bash
ngrok http 3000
```
Set Twilio webhook to: `https://YOUR_NGROK_URL/twiml/incoming`

## What Leon Needs to Provide

- [ ] Twilio Account SID and Auth Token
- [ ] A purchased Twilio phone number
- [ ] Real phone numbers for each language group
- [ ] Practice name and greeting message (or use defaults)
- [ ] Whether to add more languages

## Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `BASE_URL` | Public URL of this API | auto-detected |
| `SECRET_KEY_BASE` | Rails secret key | generate with `rails secret` |
| `RAILS_ENV` | Environment | development |

## Deployment

Deploy API to Render: `render.yaml` is pre-configured for Singapore region.
Deploy admin panel to Netlify or Render static site.

## Admin Panel

Access the admin panel at the deployed frontend URL. Login with token: `kai-admin-2026` (change this in SiteSettings after first deploy).

### API Endpoints

| Method | Path | Description |
|--------|------|-------------|
| POST | `/twiml/incoming` | Twilio webhook — initial call |
| POST | `/twiml/route` | Twilio webhook — digit routing |
| GET | `/directory_entries` | List all entries (requires X-Admin-Token header) |
| POST | `/directory_entries` | Create entry |
| PATCH | `/directory_entries/:id` | Update entry |
| DELETE | `/directory_entries/:id` | Delete entry |
| GET | `/site_settings` | List settings |
| PATCH | `/site_settings/:key` | Update setting |
| GET | `/health` | Health check |
