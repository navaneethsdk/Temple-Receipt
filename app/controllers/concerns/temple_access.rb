module TempleAccess
  extend ActiveSupport::Concern

  included do
    before_action :block_access_to_suspended_and_expired_temples
  end

  private

    def block_access_to_suspended_and_expired_temples
      if current_tenant.access_blocked?
        redirect_to temple_suspended_path
      end
    end
end
