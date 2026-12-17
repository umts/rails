# Error pages

```ruby
# config/initializers/umts.rb

UMTS::Rails.use_dynamic_error_pages!
```

```ruby
# app/controllers/errors_controller.rb

class ErrorsController < ApplicationController
  include UMTS::Rails::ErrorsController
end
```
