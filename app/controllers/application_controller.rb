class ApplicationController < ActionController::Base
  set_current_tenant_by_subdomain(:temple, :subdomain)

  include Authentication
  include Authorization
  include TempleAccess

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes
end
