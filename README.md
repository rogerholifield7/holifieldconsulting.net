# Holifield Consulting

> Engineering Tomorrow's Infrastructure

A single-page website for **Holifield Consulting** — a technical consulting firm operating at the intersection of strategy and execution.

## Live Site

**[holifieldconsulting.net](http://holifieldconsulting.net)**

## Tech Stack

- **HTML5** — semantic markup, no frameworks
- **CSS3** — custom properties, grid, flexbox, animations
- **Vanilla JS** — intersection observer, smooth scroll, form handling
- **Nginx** — reverse proxy, gzip, security headers, caching

## Features

- Dark tech aesthetic with animated gradient orbs and grid background
- Terminal-style hero section with operational status mockup
- 6 capability cards (vague/impressive, no specific services)
- 4-step methodology with code-block visual
- Contact form (front-end, needs backend wiring)
- Full Twilio-compliant SMS disclosure & privacy section
- Responsive design for mobile/tablet
- Security headers (CSP, X-Frame-Options, X-Content-Type-Options)
- Static asset caching (30 days)
- Gzip compression

## Deployment

### Prerequisites

- Nginx on Ubuntu/Debian
- SSH access to webserver

### Deploy to webserver

```bash
# Copy files
scp index.html roger@192.168.86.25:/tmp/
scp nginx/holifieldconsulting.net.conf roger@192.168.86.25:/tmp/

# On the server
sudo mkdir -p /var/www/holifieldconsulting.net
sudo cp /tmp/index.html /var/www/holifieldconsulting.net/
sudo chown -R www-data:www-data /var/www/holifieldconsulting.net
sudo chmod 644 /var/www/holifieldconsulting.net/index.html

sudo cp /tmp/holifieldconsulting.net.conf /etc/nginx/sites-available/
sudo ln -sf /etc/nginx/sites-available/holifieldconsulting.net /etc/nginx/sites-enabled/
sudo nginx -t && sudo systemctl reload nginx
```

### DNS

Point the `A` record for `holifieldconsulting.net` to the server IP.

## Project Structure

```
holifieldconsulting.net/
├── index.html              # Main website (single page)
├── nginx/
│   └── holifieldconsulting.net.conf   # Nginx site config
├── deploy.sh               # Deployment script
├── .gitignore
├── LICENSE
└── README.md
```

## SMS Compliance

The site includes a full Twilio-compliant SMS messaging disclosure covering:

- Service description
- Consent & opt-in disclosure
- Opt-out keywords (STOP, END, CANCEL, UNSUBSCRIBE, QUIT)
- HELP keyword
- Message & data rates
- Supported carriers
- Data handling & Twilio privacy policy links
- Contact for security/privacy inquiries

## License

Proprietary — Holifield Consulting. All rights reserved.
