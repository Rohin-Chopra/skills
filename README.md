# Skills

Skills for [Claude Code](https://code.claude.com). Each folder is one skill.

| Skill | What it does |
| --- | --- |
| [iphone-app](iphone-app/SKILL.md) | Build an iPhone app and run it on your own phone, starting from a Mac with nothing installed. No paid Apple account needed. |

**Browse them at [skills.rohinchopra.com](https://skills.rohinchopra.com).** On a Mac, the site has a button that opens Claude with everything filled in, so you don't need the steps below.

## Install in Claude Code

```
/plugin marketplace add Rohin-Chopra/skills
/plugin install iphone-app@rohin-skills
```

Or copy the folder yourself:

```sh
git clone https://github.com/Rohin-Chopra/skills.git
mkdir -p ~/.claude/skills
cp -R skills/iphone-app ~/.claude/skills/
```

No `git` yet? Use **Code > Download ZIP** above and copy the `iphone-app` folder to `~/.claude/skills/`.

## iphone-app

Open Claude Code and say what you want:

> Make me an iPhone app that tracks how much water I drink, and put it on my phone.

Claude checks your Mac, walks you through installing Homebrew and Xcode, writes the app, shows it in the simulator and installs it on your iPhone.

**You need** a Mac, an iPhone with a cable, a free Apple Account and roughly 50 GB of free disk space. Xcode is a big download, so the first setup is slow. After that, putting a change on your phone is one command.

**Good to know:** with a free Apple Account, the app stops opening after 7 days. Ask Claude to install it again to renew it. Your data stays.

### Without Claude

The scripts work by themselves:

```sh
cd iphone-app/scripts
./doctor.sh                           # what is missing, and how to fix it
./new-app.sh "Water Log" ~/Projects   # create an app
./run-sim.sh ~/Projects/WaterLog      # open it in the simulator
./run-phone.sh ~/Projects/WaterLog    # put it on your iPhone
```

## License

[MIT](LICENSE)

## The website

`site/` is an Astro site and `infra/` hosts it on S3 and CloudFront with Pulumi. To list a planned skill, add a Markdown file to `site/src/content/skills/`. A finished skill also needs its own plant drawing and an entry in `.claude-plugin/marketplace.json`; [DESIGN.md](DESIGN.md) explains how.

```sh
cd site && npm install && npm run dev   # work on it
infra/deploy.sh                         # publish it
```
