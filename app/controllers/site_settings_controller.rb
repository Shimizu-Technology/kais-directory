class SiteSettingsController < AdminController
  def index
    render json: SiteSetting.all
  end

  def update
    setting = SiteSetting.find_by!(key: params[:id])
    if setting.update(value: params[:value])
      render json: setting
    else
      render json: { errors: setting.errors }, status: :unprocessable_entity
    end
  end
end
