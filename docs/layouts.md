# Layouts

Batteries-included application and mailer layouts.

> [!CAUTION]
> These features use trademarks of the University of Massachusetts Amherst. Usage of these trademarks is permitted only
> for internal, non-commercial use. See the license for more information.
>
> To guard against misuse, you must explicitly opt in to make them available for use:
>
> ```ruby
> # config/initializers/umts.rb
>
> UMTS::Rails.use_university_trademarks!
> ```

## Application

Three application layouts are included. All include a standard title tag, meta tags (including favicons),
link tags, script tags, and flashes.

- `umts/bare` is as minimal as possible and has no header/footer content
- `umts/private` adds a navbar section in the header
- `umts/public` adds university branded header/footer content

```ruby
class ApplicationController < ActionController::Base
  layout 'umts/{layout}'
end
```

### Options

The following general customizations are supported. These are intentionally as limited as possible to enforce consistency
and will be expanded only if absolutely necessary.

#### Title

Add a primary page title with a conventional `content_for :title` call.

```haml
-# your_view.html.haml
- content_for :title, 'My Page' # will produce "My Page * Department or Application * UMass Amherst
```

Customize the secondary page title using the following translations.

```yaml
en:
  application:
    name: "My App"
  umts:
    department:
      name: "My Department" # if application.name is not defined
```

#### Flash

Implement custom flashes by adding a `flash` partial in your app's view path lookup chain.

```haml
-# app/view/application/_flash.html.haml

- if flash.present?
  .alert.alert-primary
    This will always be rendered in the flash section (you must conditionally
    render your content from the flash hash yourself).
```

#### Navbar (_required_ for private/public)

Implement your navbar by adding a `navbar` partial in your app's view path lookup chain.

The public/private layouts wrap the content in a styled container and assume the partial will always be defined.
If you wish to omit a navbar, use the `bare` layout instead.

```haml
-# app/view/application/_navbar.html.haml
%nav.navbar.navbar-expand
  -# ...
```

#### Department names (public)

Customize the department names using the following translations.

```yaml
en:
  umts:
    department:
      name: "My Department"
      parent_name: "My Department's Parent"
```

## Mailer

A mailer layout modeled after the official university marketing cloud template.

```ruby
class ApplicationMailer < ActionMailer::Base
  layout 'umts/mailer'
end
```

## Resource layout

Our default page layout, which includes a heading and space for bootstrap nav items. Uses a collector pattern
to cleanly collect subsections.

```haml
-# Without nav items
= render layout: 'umts/resource', locals: { heading: 'Page title' } do |resource|
  - resource.heading 'Page title'
  - resource.body do
    Page content

-# With nav items
= render layout: 'umts/resource', locals: { nav_expand: 'sm' } do |resource|
  - resource.heading 'Navigable page title'
  - resource.nav_items do
    = link_to 'Nav link', '#', class: 'nav-link'
  - resource.body do
    Navigable page content
```

## Card layout

Our card layout, which includes a heading and space for bootstrap nav items. Uses a collector pattern
to cleanly collect subsections.

Unlike the resource layout, the nav does not support collapse. If you need responsiveness you should manually
hide/show your nav items (maintain a flat version and a dropdown version).

```haml
-# Without nav items
= render layout: 'umts/card' do |card|
  - card.heading 'Card title'
  - card.body do
    Card content

-# With nav items
= render layout: 'umts/card' do |card|
  - card.heading 'Navigable card title'
  - card.nav_items do
    = link_to 'Nav link', '#', class: 'nav-link'
  - card.body do
    Navigable card content
```
