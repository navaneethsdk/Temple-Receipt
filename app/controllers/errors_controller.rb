class ErrorsController < ApplicationController
  allow_unauthenticated_access
  
  skip_before_action :block_access_to_suspended_and_expired_temples

  def not_found
    render status: :not_found
  end

  def unauthorized
    render status: :unauthorized
  end

  def temple_suspended
    render status: :unauthorized
  end
end
