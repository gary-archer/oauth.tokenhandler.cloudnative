# Cloud Native Token Handler

The token handler provides cookie-secured API entry points for an SPA that run on a BFF domain:

- The SPA calls the authorization server via the OAuth Agent, which runs behind the API gateway.
- The SPA makes API requests via the API gateway, which runs the OAuth Proxy plugin.

This deployment was adapted from the original Curity [oauth-agent-node-express](https://github.com/curityio/oauth-agent-node-express) example.

## Local Development Quick Start

Run the code sample from a terminal on Linux, macOS or Windows (with Git bash).  
The token handler uses  [Real World OAuth Development URLs](https://github.com/gary-archer/oauth.blog/blob/master/public/posts/oauth-domain-setup.mdx).  

### Prerequisites

Your local computer must have the following tools:

- Node.js 26+
- OpenSSL 3+
- Docker and Docker Compose

### Administrator Setup

You must use admin permissions to configure infrastructure before you run the code.  
First, add DNS entries to your `/etc/hosts` file:

```bash
127.0.0.1 localhost bfflocal.authsamples-dev.com
```

Then specify a secrets folder and create development certificates:

```bash
export SECRETS_FOLDER="$HOME/secrets"
mkdir -p "$SECRETS_FOLDER"
./certs/create.sh
```

Some clients may need to configure [HTTPS Trust](https://github.com/gary-archer/oauth.blog/blob/master/public/posts/developer-ssl-setup.mdx#configure-operating-system-trust) for the following SSL root certificate:

```text
./certs/authsamples-dev.ca.crt
```

### Develop the Token Handler

Run the OAuth Agent utility API locally, with an API gateway that runs the OAuth Proxy plugin:

```bash
./start.sh
```

Then test the OAuth token and cookie lifecycle:

```bash
npm test
```

When prompted, install a UI test framework that can do browser logins:

```bash
npx playwright install-deps
npx playwright install
```

When finished testing, free local resources:

```bash
./teardown.sh
```

### Deploy the Token Handler

Run both the OAuth Agent and API gateway in Docker:

```bash
export DOCKERTOKENHANDLER=true
./start.sh
```

Then test the fully deployed system:

```bash
npm test
```
