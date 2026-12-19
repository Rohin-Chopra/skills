# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Stack

Astro, static output (owner's choice). Hosted on a private S3 bucket behind CloudFront, managed with Pulumi.

## Users

Beginners first: people with an idea who have never coded, on their own Mac, deciding whether they can really do this. Developers second: they want the terminal route and the source on GitHub.

## Product Purpose

A public catalogue of skills for Claude. Each skill is a set of instructions and scripts that lets Claude guide someone through making a real thing. Success is a visitor starting a skill in Claude.

## Positioning

Each skill ends in something real in the person's hands, such as their own app open on their own iPhone, and starts from a computer with nothing installed. Claude does the coding; the person does only passwords, sign-ins and taps.

## Capabilities and Constraints

- Available: `iphone-app`. Needs a Mac, an iPhone with a cable, a free Apple Account and roughly 50 GB free. The first setup is slow because Xcode is a large download. With a free account the app stops opening after 7 days until it is installed again.
- Planned, not available: Put a website online, Apple TV app, Publish a command-line tool. Always labelled as planned.
- Skills run on the visitor's own computer, so a normal web chat is not enough.
- The catalogue grows: adding a skill should mean adding one content file.

## Evidence on Hand

- The repo: https://github.com/Rohin-Chopra/skills (MIT).
- Real simulator screenshots can be captured from the starter app.
- There are no testimonials, user counts or ratings. Do not invent any.

## Product Principles

- Show the finished thing before the steps.
- Say what it needs and what it costs before asking anyone to start.
- Plain words first; the developer route is clearly marked and never in the way.
- Never mention the owner's private projects.

## Accessibility & Inclusion

WCAG 2.2 AA. Works without JavaScript, with a keyboard and on a phone.
