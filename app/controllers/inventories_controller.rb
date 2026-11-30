class InventoriesController < ApplicationController
  before_action :authenticate_user, only: %i[new]

  def index
    @inventories = Inventory.all
  end

  def new
    @inventory = Inventory.new
    @categories = Category.all.map { |category| [category.title, category.id] }
    @tags = Tag.all.map(&:title)
  end

  def show
    @tabs = ['Items', 'Fields', 'Chat ∅', 'Settings ∅', 'Custom ID ∅', 'Access ∅', 'Stats ∅', 'Export ∅']
    @inventory = Inventory.find(params[:id])
    @fields = @inventory.fields.order(:position).paginate(page: params[:page])
    @visible_fields = @inventory.fields.where(is_displayed: true)
    @items = @inventory.items
                       .includes(:field_values)
                       .order(:created_at)
                       .paginate(page: params[:page])
    @values_hash = FieldValue
                    .where(item_id: @items.map(&:id), field_id: @visible_fields.map(&:id))
                    .map { |fieldValue| [[fieldValue.item_id, fieldValue.field_id], fieldValue.value] }
                    .to_h
  end

  def create
    @inventory = Inventory.new(inventory_params)
    @inventory.author = current_user

    if @inventory.save
      flash[:success] = "Successfully created a new inventory"
      redirect_to inventories_path, status: :see_other
    else
      flash[:warning] = "Something went wrong"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @inventory = Inventory.find(params[:id])
    
    if @inventory&.destroy
      flash[:success] = "Successfully deleted the inventory"
      redirect_to inventories_path, status: :see_other
    else
      flash[:warning] = "Failed to delete the inventory"
      render :show, status: :unprocessable_entity
    end
  end

  private

    def inventory_params
      permitted = params.require(:inventory).permit(:title, :description, :visibility, :category_id, tag_names: [])
      permitted.compact_blank
    end
end