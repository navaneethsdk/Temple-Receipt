module ApplicationCable
  class Connection < ActionCable::Connection::Base
    identified_by :current_user

    def connect
      find_tenant_by_subdomain
      set_current_user || reject_unauthorized_connection
    end

    private
      def find_tenant_by_subdomain
        return if (subdomain = request.subdomains.last).blank?

        ActsAsTenant.current_tenant = Temple.find_by(subdomain: subdomain.downcase)
      end

      def set_current_user
        return unless ActsAsTenant.current_tenant
        return unless (session = Session.find_by(id: cookies.signed[:session_id]))

        user = session.user
        self.current_user = user if user.present? && user.temple_id == ActsAsTenant.current_tenant.id
      end
  end
end
