# Path-Scoped Rules

Place `.md` files here to define rules that apply to specific directories.

## Example: `backend.md`
```markdown
# Backend Rules

Applies to: `backend/**`, `api/**`

## Code Style
- Use Rust 2021 edition
- Run `cargo clippy -- -D warnings` before commit
- All public APIs must have docs

## Testing
- Unit tests in `tests/` module
- Integration tests require `cargo test --features integration`
- Mock external services with `mockall`

## Security
- No `unsafe` without approval
- Validate all inputs with `validator` crate
- Secrets via environment variables only
```

## Example: `frontend.md`
```markdown
# Frontend Rules

Applies to: `frontend/**`, `web/**`

## Code Style
- TypeScript strict mode
- ESLint + Prettier (run `npm run lint`)
- Components in `components/`, hooks in `hooks/`

## Testing
- Unit: Vitest (`npm run test`)
- E2E: Playwright (`npm run test:e2e`)
- Storybook for component docs

## Performance
- Bundle size budget: 200KB gzipped
- Lazy load routes
- Use `React.memo` for expensive components
```

## How It Works

Rules are automatically loaded when working in matching directories. They provide context to Claude Code about project-specific conventions.