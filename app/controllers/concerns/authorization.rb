module Authorization
  extend ActiveSupport::Concern

  included do
    helper_method :require_temple_admin
  end

  private

  def require_temple_admin
    return if current_user.present? && current_user.can_edit_temple_details?

    return head :unauthorized
  end
end
