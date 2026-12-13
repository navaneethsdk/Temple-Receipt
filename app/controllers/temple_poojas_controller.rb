class TemplePoojasController < ApplicationController
  before_action :load_temple_pooja, only: [ :edit, :update ]
  before_action :require_temple_admin, only: [ :update ]

  def index
    @temple_poojas = TemplePooja.includes(:pooja)
  end

  def edit
  end

  def update
    if @temple_pooja.update(temple_pooja_params.permit(:price))
      redirect_to temple_poojas_path, notice: "Pooja updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def temple_pooja_params
    params.require(:temple_pooja).permit(:pooja_id, :price)
  end

  def load_temple_pooja
    @temple_pooja = TemplePooja.find(params[:id])
  end
end
