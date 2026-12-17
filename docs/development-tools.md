# Development tools

Shared configuration for the following development tools are provided.

## haml-lint

There is no support for sharing `exclude` settings, so they must be specified explicitly.

```yaml
# .haml-lint.yml
exclude:
  - ".bundle/**/*"
  - "vendor/**/*"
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

## rspec

```ruby
# spec/spec_helper.rb
require 'umts/rails/rspec'

UMTS::Rails::RSpec.use_default_spec_helper!
```

```ruby
# spec/rails_helper.rb

ENV['RAILS_ENV'] ||= 'test'
require_relative '../config/environment'

UMTS::Rails::RSpec.use_default_rails_helper!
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
