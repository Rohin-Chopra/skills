const REPO = 'https://github.com/Rohin-Chopra/skills';

/** The message that gets Claude to fetch a skill and follow it. The visitor's idea goes on the end. */
export function promptFor(id: string, goal: string) {
  return `I want to ${goal}. I'm new to this, so please go one step at a time.

First get the "${id}" skill from ${REPO}: download ${REPO}/archive/refs/heads/main.tar.gz with curl, copy its ${id} folder to ~/.claude/skills/${id}, then read SKILL.md in that folder and follow it with me.

My idea: `;
}

/** Opens a new Code session in the Claude desktop app with the message filled in. */
export const claudeLink = (prompt: string) => `claude://code/new?q=${encodeURIComponent(prompt)}`;
export const DOWNLOAD = 'https://claude.com/download';
export const GITHUB = REPO;
