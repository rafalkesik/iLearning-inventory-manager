class FieldsController < ApplicationController
  before_action :authenticate_user
  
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
  end

  private

    def field_params
      params.require(:field).permit(:title, :description, :field_type, :is_displayed)
    end
end