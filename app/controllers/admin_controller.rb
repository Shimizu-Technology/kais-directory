class AdminController < ApplicationController
  before_action :authenticate_admin!

  private

  def authenticate_admin!
    expected = SiteSetting.find_by(key: 'admin_token')&.value || 'kai-admin-2026'
    provided = request.headers['X-Admin-Token'] || params[:token]
    render json: { error: 'Unauthorized' }, status: :unauthorized if provided != expected
  end
end
