import { defineCollection } from 'astro:content';
import { glob } from 'astro/loaders';
import { z } from 'astro/zod';

// One Markdown file per skill. The file name is the URL and the skill's folder in the repo.
const base = {
  name: z.string(),
  summary: z.string(),
  colour: z.enum(['red', 'violet', 'marigold', 'blue']),
  art: z.enum(['phone', 'browser', 'tv', 'terminal']),
  order: z.number(),
};

export const collections = {
  skills: defineCollection({
    loader: glob({ pattern: '*.md', base: './src/content/skills' }),
    schema: z.discriminatedUnion('status', [
      z.object({ ...base, status: z.literal('planned') }),
      z.object({
        ...base,
        status: z.literal('ready'),
        needsShort: z.string(),
        ideaLabel: z.string(),
        ideaExample: z.string(),
        goal: z.string(),
        needs: z.array(z.object({ item: z.string(), note: z.string() })),
        steps: z.array(z.object({ title: z.string(), text: z.string(), you: z.string() })),
        limits: z.array(z.string()),
      }),
    ]),
  }),
};
