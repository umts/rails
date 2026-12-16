# Linters

Shared configuration for the following linters are provided.

## haml-lint

```yaml
# .haml-lint.yml
inherit_gem:
  umts-rails: config/haml-lint.yml
```

## oxfmt

```typescript
// oxfmt.config.ts
export { default } from "@umts/rails/oxfmt";
```

## oxlint

```typescript
// oxlint.config.ts
export { default } from "@umts/rails/oxlint";
```

## rubocop

```yaml
# .rubocop.yml
inherit_gem:
  umts-rails: config/rubocop.yml
```

## stylelint

```typescript
// stylelint.config.js
export { default } from "@umts/rails/stylelint";
```
