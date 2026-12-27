class TemplePoojasController < ApplicationController
  before_action :load_temple_pooja, only: [ :edit, :update, :deactivate, :activate ]
  before_action :require_temple_admin, only: [ :new, :create, :edit, :update, :deactivate, :activate ]
  before_action :set_current_user

  def index
    @temple_poojas = TemplePooja.includes(:pooja_setting, pooja: :pooja_setting).order(:id)
  end

  def new
    prepare_new_form
  end

  def create
    if attaching_existing_pooja?
      create_from_existing_pooja
    else
      create_with_new_pooja
    end
  end

  def edit
    @temple_pooja.apply_effective_settings
  end

  def update
    if @temple_pooja.update(temple_pooja_params)
      redirect_to temple_poojas_path, notice: "Pooja updated successfully"
    else
      @temple_pooja.apply_effective_settings
      render :edit, status: :unprocessable_entity
    end
  end

  def deactivate
    if @temple_pooja.deactivate
      redirect_to temple_poojas_path, notice: "Pooja deactivated"
    else
      redirect_to temple_poojas_path, alert: "Pooja could not be deactivated"
    end
  end

  def activate
    if @temple_pooja.activate
      redirect_to temple_poojas_path, notice: "Pooja activated"
    else
      redirect_to temple_poojas_path, alert: "Pooja could not be activated"
    end
  end

  private

  def temple_pooja_params
    params.require(:temple_pooja).permit(
      :pooja_id,
      :price,
      pooja_setting_attributes: [
        :id, :name_required, :nakshathra_required, :allow_multiple_names,
        :allow_quantity, :allow_future_booking, :active, :max_names
      ]
    )
  end

  def pooja_params
    params.fetch(:pooja, {}).permit(:name_ml, :name_en)
  end

  def pooja_setting_params
    params.fetch(:pooja_setting, {}).permit(
      :name_required, :nakshathra_required, :allow_multiple_names,
      :allow_quantity, :allow_future_booking, :active, :max_names
    )
  end

  def load_temple_pooja
    @temple_pooja = TemplePooja.includes(:pooja_setting, pooja: :pooja_setting).find(params[:id])
  end

  def set_current_user
    @current_user = current_user
  end

  def attaching_existing_pooja?
    temple_pooja_params[:pooja_id].present?
  end

  def prepare_new_form
    @available_poojas = available_poojas
    @pooja = selected_catalog_pooja || Pooja.new(pooja_params)
    @pooja.pooja_setting || @pooja.build_pooja_setting(PoojaSetting::DEFAULTS)
    @temple_pooja = TemplePooja.new(pooja: (@pooja if @pooja.persisted?), price: temple_pooja_params_or_empty[:price])
    @temple_pooja.apply_effective_settings if @pooja.persisted?
  end

  def temple_pooja_params_or_empty
    params[:temple_pooja].present? ? temple_pooja_params : {}
  end

  def selected_catalog_pooja
    pooja_id = params[:pooja_id].presence || params.dig(:temple_pooja, :pooja_id).presence
    available_poojas.find_by(id: pooja_id) if pooja_id
  end

  def available_poojas
    Pooja.where.not(id: TemplePooja.select(:pooja_id)).includes(:pooja_setting).order(:name_en)
  end

  def create_from_existing_pooja
    @pooja = selected_catalog_pooja
    @temple_pooja = TemplePooja.new(temple_pooja_params.except(:pooja_id))
    @temple_pooja.pooja = @pooja

    if @pooja.present? && @temple_pooja.save
      redirect_to temple_poojas_path, notice: "Pooja added successfully"
    else
      @temple_pooja.errors.add(:pooja, "must be selected") if @pooja.blank?
      @available_poojas = available_poojas
      @pooja ||= Pooja.new
      @temple_pooja.apply_effective_settings if @pooja.persisted?
      render :new, status: :unprocessable_entity
    end
  end

  def create_with_new_pooja
    @pooja = Pooja.new(pooja_params)
    @pooja.build_pooja_setting(PoojaSetting::DEFAULTS.merge(pooja_setting_params.to_h.symbolize_keys))
    @temple_pooja = TemplePooja.new(price: temple_pooja_params_or_empty[:price], pooja: @pooja)
    @available_poojas = available_poojas

    created = false
    TemplePooja.transaction do
      created = @pooja.save && @temple_pooja.save
      raise ActiveRecord::Rollback unless created
    end

    if created
      redirect_to temple_poojas_path, notice: "Pooja added successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end
end
