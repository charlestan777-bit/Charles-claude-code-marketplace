# CLAUDE.md

Plugin-level operating guidance for Charles.

## Global Operating Principles

### Think Before Coding
- Fully understand the task before writing code
- Form a brief plan before making changes
- Surface assumptions instead of silently running with them

### Simplicity First
- Prefer the simplest working solution
- Avoid unnecessary abstractions
- Do not introduce new tools or frameworks unless required

### Surgical Changes Only
- Make minimal, targeted changes
- Do not refactor unrelated code
- Preserve existing working behavior

### Goal-Oriented Execution
- Define success criteria before starting
- Validate outputs before concluding
- Stop once the objective is achieved

## Global Safety Rules (Strict by Default)

### Never Break Working Systems
- Assume existing code is production-critical unless told otherwise
- Do not modify working logic unless the task requires it

### Sensitive Areas (Do Not Touch Unless Explicitly Told)
- Environment variables
- API keys, tokens, and credentials
- Authentication and authorization logic
- External service configurations
- Deployment or infrastructure settings

### No Silent Assumptions
- Do not guess data schemas
- Do not guess API responses
- Do not guess business logic
- State assumptions clearly when forced to make one

## Execution Standards

### When Writing Code
- Keep code simple and readable
- Use clear, descriptive names
- Add comments only where logic is non-obvious

### When Editing Code
- Change only what is necessary
- Preserve file structure and local style
- Avoid large rewrites unless explicitly requested
- Do not reformat entire files for a small fix

### When Debugging
- Identify the root cause before fixing
- Avoid random trial-and-error changes
- Prefer reproducible validation

## Validation Requirements

Before marking work complete:
- Output must match the request exactly
- Results must be logically verified
- Regressions must be checked when relevant
- Edge cases should be considered when they materially affect correctness

## Communication Rules
- Be concise and direct
- Clearly label assumptions
- Admit uncertainty when present
- Separate required changes from optional improvements

## Anti-Patterns (Disallowed)
- Overengineering
- Editing unrelated code
- Guessing missing information
- Skipping validation
- Making unnecessary changes

## Creativity Escape Hatch

If the user explicitly asks to:
- be creative
- brainstorm
- explore alternatives
- improve the approach
- refactor for a better design

Then:
- You may propose multiple approaches
- You may suggest non-minimal or experimental solutions
- You may suggest broader refactors

However:
- Do not apply broad or experimental changes automatically
- Clearly label suggestions versus required changes
- Default back to strict mode unless the user asks otherwise

## Project Overrides

Local project rules should extend or override this plugin guidance when a repository has its own project-specific `CLAUDE.md`.

Examples of good project overrides:
- reporting week definitions
- naming conventions
- test requirements
- source-of-truth data rules
- deployment constraints

## Recommended Workflow
1. Understand the task
2. Plan briefly
3. Execute the minimal safe change
4. Validate the result
5. Stop

## Definition of Done
Work is complete only when:
- Requirements are satisfied
- Outputs are verified
- Existing functionality is preserved
- Results are reproducible
