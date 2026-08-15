# 🤖 Free Claude Code on Android

Run **Claude Code on Android** using:

**Android → Termux → Ubuntu (PRoot) → Node.js → Claude Code → OpenRouter**

This project provides a practical way to run Claude Code on Android ARM64/AArch64 devices by running it inside an Ubuntu environment through `proot-distro`.

> ⚠️ **IMPORTANT**
>
> This project does **not** make Anthropic's paid Claude API unlimited or free.
>
> Claude Code is used as the coding-agent interface, while OpenRouter is used as the API/model backend. OpenRouter's free models have usage limits, rate limits, and availability can change.

---

## ⭐ Support the project

If this project helped you:

- ⭐ **Star this repository**
- Share it with other developers and students
- 📺 Watch the complete setup tutorial on **AKM stem lab**
- 🔔 Subscribe to **AKM stem lab**
- Share the project with other Android developers

Made with ❤️ by **AKM stem lab**

---

# 🧩 What are we building?

```text
┌─────────────────────────────────────┐
│          📱 Android Phone/Tab       │
└──────────────────┬──────────────────┘
                   │
                   ▼
┌─────────────────────────────────────┐
│              Termux                 │
│        Android terminal             │
└──────────────────┬──────────────────┘
                   │
                   ▼
┌─────────────────────────────────────┐
│        Ubuntu through PRoot          │
│           Linux ARM64               │
└──────────────────┬──────────────────┘
                   │
                   ▼
┌─────────────────────────────────────┐
│          Node.js + npm              │
└──────────────────┬──────────────────┘
                   │
                   ▼
┌─────────────────────────────────────┐
│           Claude Code               │
│         Coding Agent                │
└──────────────────┬──────────────────┘
                   │
                   ▼
┌─────────────────────────────────────┐
│          OpenRouter API             │
└──────────────────┬──────────────────┘
                   │
                   ▼
┌─────────────────────────────────────┐
│       Available Free Model          │
└─────────────────────────────────────┘
```

---
# 📥 Required Downloads & Links

Before starting, install the required apps and create an OpenRouter account.

### 📱 1. Install Termux

We recommend getting Termux through F-Droid.

👉 **[Download Termux from F-Droid](https://f-droid.org/packages/com.termux/)**

> ⚠️ Use a current supported Termux build. Avoid downloading Termux APKs from random third-party websites.

### 🛍️ 2. F-Droid

If F-Droid is not installed yet:

👉 **[Download F-Droid](https://f-droid.org/)**

Then search for **Termux** and install it.

### 🤖 3. OpenRouter

OpenRouter provides the API/model backend used by this project.

👉 **[OpenRouter](https://openrouter.ai/)**

Create an account and generate an API key.

> 🔐 **NEVER publish your OpenRouter API key on GitHub.**
>
> Your API key is private. Do not put it in this README, screenshots, source code, or public `.env` files.

### 📺 4. AKM stem lab — Complete Video Tutorial

Want to watch the complete setup instead of following only the README?

👉 **[AKM stem lab — YouTube](https://www.youtube.com/@akmstemlab)**

Subscribe to **@akmstemlab** for tutorials and projects about:

- 🤖 Artificial Intelligence
- 🐍 Python
- 🧠 Machine Learning
- 💻 Programming
- 🐧 Linux
- 🔬 STEM
- 🚀 Open-source projects

⭐ If this project helped you, please **star this repository** and share it with someone who wants to run AI coding tools on Android.

---

# 📱 Mobile requirements

## Minimum recommended requirements

| Requirement | Recommended |
|---|---|
| Android | Android 8+ |
| CPU | ARM64 / AArch64 |
| RAM | 4 GB minimum |
| RAM | 6–8 GB recommended |
| Free storage | 4 GB minimum |
| Recommended storage | 8+ GB |
| Internet | Required |
| Termux | Current supported build |
| Architecture | ARM64 / AArch64 |

Claude Code runs inside Ubuntu, so having additional RAM and storage makes the experience smoother.

---

# 🏗️ Why Ubuntu is required

Claude Code cannot currently use its native Linux ARM64 binary directly when Node reports Android as the operating system.

For example, directly inside Termux:

```bash
node -p "process.platform + ' ' + process.arch"
```

may return:

```text
android arm64
```

Claude Code can then report:

```text
Native binaries for linux-arm64-android are not available
```

Ubuntu through `proot-distro` changes the environment seen by Node.

Inside Ubuntu:

```bash
node -p "process.platform + ' ' + process.arch"
```

should return:

```text
linux arm64
```

This allows Claude Code to use its Linux ARM64 native binary.

---

# 🚀 COMPLETE INSTALLATION

## Step 1 — Install Termux

Install a current supported version of Termux.

Open Termux.

### Update Termux

```bash
pkg update -y && pkg upgrade -y
```

### Install required packages

```bash
pkg install -y proot-distro git curl
```

---

# Step 2 — Check your Android architecture

Run:

```bash
uname -m
```

Expected:

```text
aarch64
```

You can also run:

```bash
uname -o
```

Expected:

```text
Android
```

You can check Node as well:

```bash
node -p "process.platform + ' ' + process.arch"
```

If Claude Code is being run directly inside Termux, you may see:

```text
android arm64
```

That is why we use Ubuntu.

---

# Step 3 — Install Ubuntu

Run this in **Termux**:

```bash
proot-distro install ubuntu
```

Wait for the installation to finish.

---

# Step 4 — Enter Ubuntu

Run:

```bash
proot-distro login ubuntu
```

You should see something similar to:

```text
root@localhost:~#
```

## ⚠️ IMPORTANT

From this point onward, commands are being executed **inside Ubuntu**.

Do not confuse:

```text
~ $
```

with:

```text
root@localhost:~#
```

### Termux

```text
~ $
```

### Ubuntu

```text
root@localhost:~#
```

---

# 🐧 UBUNTU SETUP

Everything in this section should be executed **inside Ubuntu**.

---

# Step 5 — Update Ubuntu

```bash
apt update
```

Upgrade installed packages:

```bash
apt upgrade -y
```

Install basic dependencies:

```bash
apt install -y curl ca-certificates git
```

---

# Step 6 — Install Node.js

We recommend using NodeSource instead of trying to install Ubuntu's `npm` package separately.

Run:

```bash
curl -fsSL https://deb.nodesource.com/setup_22.x | bash -
```

Then:

```bash
apt install -y nodejs
```

---

# Step 7 — Verify Node.js

Check Node:

```bash
node -v
```

Check npm:

```bash
npm -v
```

Check the operating system and architecture:

```bash
node -p "process.platform + ' ' + process.arch"
```

Expected:

```text
linux arm64
```

You can also check:

```bash
uname -m
```

Expected:

```text
aarch64
```

---

# Step 8 — Install Claude Code

Inside Ubuntu:

```bash
npm install -g @anthropic-ai/claude-code
```

Check the installation:

```bash
claude --version
```

You should get something similar to:

```text
2.x.x (Claude Code)
```

The exact version may be different.

---

# 🔑 Step 9 — Create an OpenRouter API key

Create an OpenRouter account and generate an API key.

## 🔐 NEVER publish your API key

Never put a real API key inside:

- `README.md`
- GitHub source files
- shell scripts
- screenshots
- GitHub Issues
- Discord
- Telegram
- YouTube comments
- public `.env` files
- public configuration files

Never commit:

```text
sk-or-v1-xxxxxxxxxxxxxxxx
```

to GitHub.

---

# 🚨 If you accidentally expose your API key

Immediately:

```text
1. Revoke the exposed key.
2. Create a new key.
3. Update your local configuration.
4. Never reuse the exposed key.
```

Simply deleting the key from the latest GitHub commit is **not enough** because it may still exist in Git history.

---

# ⚙️ Step 10 — Configure OpenRouter

Set the OpenRouter endpoint:

```bash
export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
```

Set your API key:

```bash
export ANTHROPIC_AUTH_TOKEN="YOUR_OPENROUTER_API_KEY"
```

Replace:

```text
YOUR_OPENROUTER_API_KEY
```

with your own key.

For example:

```bash
export ANTHROPIC_AUTH_TOKEN="sk-or-v1-YOUR-KEY-HERE"
```

### ⚠️ Do NOT paste your real key into this README.

---

# 🆓 Step 11 — Select a free OpenRouter model

You can use:

```bash
export ANTHROPIC_MODEL="openrouter/free"
```

This tells OpenRouter to use its available free-model routing.

Free-model availability can change.

OpenRouter may also change:

- available models
- rate limits
- context limits
- tool-calling support
- daily limits
- routing behavior

Therefore, a model that works today may be unavailable later.

---

# 🧪 Step 12 — Verify the configuration

Run:

```bash
echo "$ANTHROPIC_BASE_URL"
```

Expected:

```text
https://openrouter.ai/api
```

Check the model:

```bash
echo "$ANTHROPIC_MODEL"
```

Expected:

```text
openrouter/free
```

Check that the API key variable exists:

```bash
if [ -n "$ANTHROPIC_AUTH_TOKEN" ]; then
    echo "API key is configured"
else
    echo "API key is NOT configured"
fi
```

This does **not** print the API key.

---

# 🤖 Step 13 — Start Claude Code

Create a projects directory:

```bash
mkdir -p ~/projects
```

Create a test project:

```bash
mkdir -p ~/projects/test-project
```

Enter it:

```bash
cd ~/projects/test-project
```

Then start Claude Code:

```bash
claude
```

---

# 🧪 Test it

Inside Claude Code, try:

```text
Create a simple school landing page using HTML and CSS.

Create the required files in the current project directory.

Keep the design clean, responsive and suitable for a school website.
```

Claude Code should be able to inspect the project and create or modify files.

---

# ⚠️ VERY IMPORTANT: Shell vs Claude Code

This is one of the most common mistakes.

If you see:

```text
root@localhost:~#
```

you are in the **Linux shell**.

If you see:

```text
❯
```

you are inside **Claude Code**.

---

## Shell command

This should be typed into the Linux shell:

```bash
export ANTHROPIC_MODEL="openrouter/free"
```

## Claude prompt

This should be typed into Claude Code:

```text
Create a landing page for my school.
```

Do NOT type:

```text
make a landing page
```

into the Linux shell.

Linux will interpret `make` as a program.

You may then see:

```text
make: command not found
```

That does **not** mean Claude Code is broken.

---

# 🔄 Starting Claude Code again

When you open Termux again:

## 1. Enter Ubuntu

```bash
proot-distro login ubuntu
```

## 2. Set OpenRouter variables

```bash
export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
export ANTHROPIC_AUTH_TOKEN="YOUR_OPENROUTER_API_KEY"
export ANTHROPIC_MODEL="openrouter/free"
```

## 3. Enter your project

```bash
cd ~/projects/test-project
```

## 4. Start Claude

```bash
claude
```

---

# 💾 Recommended: Save configuration safely

Instead of manually entering the environment variables every time, create a private configuration file.

Create the directory:

```bash
mkdir -p ~/.config/claude-openrouter
```

Create the configuration file:

```bash
nano ~/.config/claude-openrouter/env
```

Put this inside:

```bash
export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
export ANTHROPIC_AUTH_TOKEN="YOUR_OPENROUTER_API_KEY"
export ANTHROPIC_MODEL="openrouter/free"
```

Save the file.

Then protect it:

```bash
chmod 600 ~/.config/claude-openrouter/env
```

Load it:

```bash
source ~/.config/claude-openrouter/env
```

Check:

```bash
echo "$ANTHROPIC_MODEL"
```

Expected:

```text
openrouter/free
```

---

# 🔒 Better configuration method

If this repository contains a configuration script such as:

```text
configure-openrouter.sh
```

run:

```bash
bash configure-openrouter.sh
```

The script should ask for the API key interactively and store it outside the Git repository.

Recommended location:

```text
~/.config/claude-openrouter/env
```

Recommended permissions:

```text
600
```

This means only the current user should be able to read the configuration file.

---

# 📁 Recommended project workflow

Create the projects directory:

```bash
mkdir -p ~/projects
```

Enter it:

```bash
cd ~/projects
```

Create a project:

```bash
mkdir my-project
```

Enter the project:

```bash
cd my-project
```

Load the OpenRouter configuration:

```bash
source ~/.config/claude-openrouter/env
```

Start Claude Code:

```bash
claude
```

---

# 🆓 About the "free" model

This project uses:

```bash
export ANTHROPIC_MODEL="openrouter/free"
```

This does **not** mean unlimited AI usage.

It means the request is routed through OpenRouter's available free-model infrastructure.

Free models can have:

- request limits
- rate limits
- context limits
- daily limits
- temporary unavailability
- model-specific restrictions

Free model availability can change at any time.

---

# ❌ This project does NOT provide

This project does not provide:

❌ Unlimited Claude API usage

❌ Free Anthropic API credits

❌ Unlimited OpenRouter requests

❌ Bypassing API limits

❌ Bypassing authentication

❌ Bypassing payment systems

❌ A hacked Claude subscription

❌ A hacked OpenRouter account

---

# ✅ This project DOES provide

It provides a way to run:

```text
Claude Code
      ↓
Android
      ↓
Termux
      ↓
Ubuntu / PRoot
      ↓
Node.js
      ↓
OpenRouter
      ↓
Available model
```

using a free OpenRouter model when one is available.

---

# 🛠️ TROUBLESHOOTING

## Error: Native binaries for linux-arm64-android are not available

If you see:

```text
Native binaries for linux-arm64-android are not available
```

you are probably running Claude Code directly inside Termux.

Check:

```bash
node -p "process.platform + ' ' + process.arch"
```

If you see:

```text
android arm64
```

enter Ubuntu:

```bash
proot-distro login ubuntu
```

Then check again:

```bash
node -p "process.platform + ' ' + process.arch"
```

You want:

```text
linux arm64
```

Then install Claude Code inside Ubuntu:

```bash
npm install -g @anthropic-ai/claude-code
```

Check:

```bash
claude --version
```

---

# ❌ Error: container 'ubuntu' is not installed

Run this in Termux:

```bash
proot-distro install ubuntu
```

Then:

```bash
proot-distro login ubuntu
```

---

# ❌ Error: npm dependency conflicts in Ubuntu

You may see many errors such as:

```text
Depends: node-...
but it is not going to be installed
```

This can happen when Ubuntu's `npm` package is being mixed with another Node.js installation.

Do not blindly keep installing Ubuntu's `npm` package.

Check:

```bash
which node
```

```bash
which npm
```

```bash
node -v
```

```bash
npm -v
```

Then:

```bash
claude --version
```

If Claude Code already works, there is no reason to reinstall npm just because `apt` displayed an npm dependency error.

---

# ❌ Error: Claude Code says native binary not installed

If this appears:

```text
Error: claude native binary not installed.
```

check:

```bash
node -p "process.platform + ' ' + process.arch"
```

If the output is:

```text
android arm64
```

you are in Termux.

Enter Ubuntu:

```bash
proot-distro login ubuntu
```

Then:

```bash
node -p "process.platform + ' ' + process.arch"
```

Expected:

```text
linux arm64
```

Then:

```bash
npm install -g @anthropic-ai/claude-code
```

Finally:

```bash
claude --version
```

---

# ❌ Error: 402 requires more credits

Example:

```text
API Error: 402

This request requires more credits
```

This is generally an OpenRouter request/model/credit issue rather than a Termux installation problem.

Check:

```bash
echo "$ANTHROPIC_MODEL"
```

Try:

```bash
export ANTHROPIC_MODEL="openrouter/free"
```

Then restart Claude Code.

Free models still have usage restrictions.

If OpenRouter reports that the selected model requires credits, select an actually available free model from OpenRouter's current model list.

---

# ❌ Error: requested 64000 tokens but only 1587 are available

You may see an error similar to:

```text
This request requires more credits, or fewer max_tokens.

You requested up to 64000 tokens
```

This means the request's token budget is too large for the available OpenRouter balance/limit/model configuration.

It is **not** an Android installation problem.

Try a currently available free model:

```bash
export ANTHROPIC_MODEL="openrouter/free"
```

Then restart Claude Code.

If the error remains, the selected free route may not support the requested context/tool configuration at that moment.

---

# ❌ Error: make command not found

If you type:

```text
make a landing page
```

into the Linux shell, you may get:

```text
make: command not found
```

You do not need `make` to ask Claude Code to create a landing page.

Instead:

```bash
claude
```

Then inside Claude Code:

```text
Create a landing page for my school.
```

---

# ❌ Commands are being interpreted by Claude

If your screen shows:

```text
❯
```

you are inside Claude Code.

If you type:

```text
export ANTHROPIC_MODEL="openrouter/free"
```

Claude may interpret it as a prompt instead of a shell command.

Exit Claude Code with:

```text
Ctrl+C
```

until you return to:

```text
root@localhost:~#
```

Then execute the shell command.

---

# 🔐 Security

This repository should never contain real credentials.

Never commit:

```text
API keys
passwords
tokens
cookies
private credentials
personal information
```

Do not create a public file containing:

```bash
export ANTHROPIC_AUTH_TOKEN="sk-or-v1-REAL-KEY"
```

Instead use a private configuration file such as:

```text
~/.config/claude-openrouter/env
```

and protect it:

```bash
chmod 600 ~/.config/claude-openrouter/env
```

---

# 🚨 API key safety checklist

Before pushing this project to GitHub, search your repository for:

```text
sk-or-
```

Also check:

```text
.env
```

and:

```text
ANTHROPIC_AUTH_TOKEN
```

A real API key should never appear in the repository.

---

# ⚡ Performance

PRoot is not the same as native Linux.

You may experience:

- slower package installation
- slower shell commands
- filesystem overhead
- higher RAM usage
- additional storage usage
- some Linux features behaving differently

The actual AI inference happens remotely through the API.

The Android device mainly runs:

```text
Termux
Ubuntu
Node.js
Claude Code
Project tools
```

---

# 📦 Updating Claude Code

Enter Ubuntu:

```bash
proot-distro login ubuntu
```

Update Claude Code:

```bash
npm install -g @anthropic-ai/claude-code@latest
```

Check:

```bash
claude --version
```

---

# 🔄 Updating Ubuntu packages

Inside Ubuntu:

```bash
apt update && apt upgrade -y
```

---

# 🧹 Uninstall Claude Code

Inside Ubuntu:

```bash
npm uninstall -g @anthropic-ai/claude-code
```

---

# 🧹 Remove Ubuntu

First exit Ubuntu:

```bash
exit
```

Then run this in Termux:

```bash
proot-distro remove ubuntu
```

---

# 🧪 Useful diagnostic commands

If something goes wrong, run these:

```bash
uname -m
```

```bash
uname -o
```

```bash
node -v
```

```bash
npm -v
```

```bash
node -p "process.platform + ' ' + process.arch"
```

```bash
which node
```

```bash
which npm
```

```bash
claude --version
```

---

# 📋 Full diagnostic command

Inside Ubuntu:

```bash
echo "===== SYSTEM ====="
uname -m
uname -o

echo "===== NODE ====="
node -v
npm -v
node -p "process.platform + ' ' + process.arch"

echo "===== PATH ====="
which node
which npm
which claude

echo "===== CLAUDE ====="
claude --version

echo "===== OPENROUTER ====="
echo "BASE URL: $ANTHROPIC_BASE_URL"
echo "MODEL: $ANTHROPIC_MODEL"

if [ -n "$ANTHROPIC_AUTH_TOKEN" ]; then
    echo "API KEY: configured"
else
    echo "API KEY: NOT configured"
fi
```

---

# 🆘 If you still have problems

Collect the output of:

```bash
uname -m
uname -o
node -v
npm -v
node -p "process.platform + ' ' + process.arch"
which node
which npm
which claude
claude --version
```

**Never include your API key when posting troubleshooting information.**

---

# 🤝 Contributing

Pull requests are welcome.

Useful contributions include:

- Android device testing
- ARM64 testing
- Termux compatibility improvements
- Ubuntu/PRoot fixes
- OpenRouter compatibility
- Claude Code compatibility testing
- Documentation improvements
- Installation improvements
- Bug fixes
- Performance improvements

Never submit:

```text
API keys
passwords
tokens
private credentials
cookies
personal information
```

---

# 📺 AKM stem lab

This project was created by **AKM stem lab** to make experimentation with AI coding agents on Android easier.

Topics covered by AKM stem lab include:

- 🤖 Artificial Intelligence
- 🐍 Python
- 🧠 Machine Learning
- 💻 Programming
- 🐧 Linux
- 🔬 STEM
- 🧪 Research projects
- 🌐 Open-source projects

If this project helped you:

### ⭐ Star the repository

### 📺 Watch the complete setup demonstration on AKM stem lab

### 🔔 Subscribe to AKM stem lab

Share this project with someone who wants to experiment with AI coding agents on Android.

---

# ⚠️ Disclaimer

This is a community project.

It is **not affiliated with or endorsed by**:

- Anthropic
- OpenRouter
- Termux
- Ubuntu

Claude Code, Anthropic, OpenRouter, Termux, and Ubuntu are trademarks, products, or projects of their respective owners.

Always follow the terms, policies, and usage restrictions of the services you use.

---

# ⭐ If this helped you

If this repository helped you run Claude Code on Android:

**⭐ Star the repository**

**📺 Watch the complete tutorial on AKM stem lab**

**🔔 Subscribe to AKM stem lab**

**📢 Share the project**

---

## Made with ❤️ by AKM stem lab
