# Docker sbx kit for Pi running Deepseek

The official docker sbx kit for Pi only supports anthropic's models. This modifies that kit to support an agent with Deepseek's models via a Deepseek API key.

## Steps

1. Clone repo

```bash
mkdir -p ~/sbx-kits && cd ~/sbx-kits
git clone https://github.com/sidequestboy/sbx-pi-kit-deepseek ~/sbx-kits/pi-deepseek
```

2. Get and set the deepseek API key

Since deepseek is not recognized as a service in sbx, we use the `set-custom` subcommand:

```bash
sbx secret set-custom --host api.deepseek.com --env DEEPSEEK_API_KEY --value-stdin
```

3. Run agent with current directory mounted

```bash
sbx run ~/sbx-kits/pi-deepseek/ .
```

