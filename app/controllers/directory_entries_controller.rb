class DirectoryEntriesController < AdminController
  def index
    render json: DirectoryEntry.order(:display_order)
  end

  def show
    render json: DirectoryEntry.find(params[:id])
  end

  def create
    entry = DirectoryEntry.new(entry_params)
    if entry.save
      render json: entry, status: :created
    else
      render json: { errors: entry.errors }, status: :unprocessable_entity
    end
  end

  def update
    entry = DirectoryEntry.find(params[:id])
    if entry.update(entry_params)
      render json: entry
    else
      render json: { errors: entry.errors }, status: :unprocessable_entity
    end
  end

  def destroy
    DirectoryEntry.find(params[:id]).destroy
    head :no_content
  end

  private

  def entry_params
    params.require(:directory_entry).permit(:language_name, :language_code, :phone_number, :keypress, :display_order, :active)
  end
end
