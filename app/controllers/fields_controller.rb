class FieldsController < ApplicationController
  before_action :authenticate_user
  before_action :verify_fields_selected, only: %i[bulk_destroy]

  
  def new
    @inventory = Inventory.find(params[:inventory_id])
    @field = Field.new
    @field_types = Field.field_types.keys.map { |type| [type.humanize, type] }
  end

  def create
    @inventory = Inventory.find(params[:inventory_id])
    @field = @inventory.fields.new(field_params)

    if @field.save
      flash[:success] = "Created field successfully"
      redirect_to inventory_path(@inventory), status: :see_other
    else
      render :new, status: :unprocessable_entity
    end
  end

  def move
    inventory = Inventory.find(params[:inventory_id])

    inventory.with_lock do
      field = inventory.fields.find(params[:id])
      field.insert_at(params.require(:position).to_i)
    end

    head :no_content
  end

  def bulk_destroy
    Field.where(id: params[:field_ids]).destroy_all

    flash[:success] = "Successfully deleted fields"
    redirect_to inventory_path(params[:inventory_id]), status: :see_other
  end

  private

    def verify_fields_selected
      return if params[:field_ids].present?
      redirect_back fallback_location: root_path, alert: "No fields selected", status: :see_other
    end

    def field_params
      params.require(:field).permit(:title, :description, :field_type, :is_displayed)
    end
end