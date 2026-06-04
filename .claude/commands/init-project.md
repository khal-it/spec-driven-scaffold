# Initialize Project from Scaffold

Run the scaffold init script, then guide the user through the remaining setup steps.

## Steps

1. **Run the init script.** Execute `./scaffold-init.sh` in the project root. It will prompt for project name, slug, description, email, and tech stack, then substitute all `{{PLACEHOLDER}}` tokens across files and clean up scaffold files.

2. **Run `openspec init`.** This generates the OpenSpec `.claude` commands and skills. Run: `openspec init`

3. **Tell the user to run `/init`.** You cannot invoke `/init` yourself (slash commands cannot call other slash commands). Tell the user: "Now run `/init` to generate your CLAUDE.md. Once it's done, I'll add the @-imports."

4. **After the user confirms `/init` is done**, append these lines to the end of `CLAUDE.md`:

```
## Imported Context

@ARCHITECTURE.md
@AGENTS.md
@TESTING.md
```

5. **Stage and summarize.** Run `git add -A` and tell the user what was set up. Suggest they review and commit.
