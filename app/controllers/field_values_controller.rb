class FieldValuesController < ApplicationController
  def bulk_update
    @item = Item.find(params[:item_id])
    @field_value_hash = params[:values]
    @keys = @field_value_hash.keys

    ActiveRecord::Base.transaction do
      @keys.each do |key|
        field_value = FieldValue.find_by(field_id: key, item_id: params[:item_id])
        value = @field_value_hash[key]

        if field_value.nil?
          @item.field_values.create!(field_id: key, value: value)
        elsif (value != field_value&.value)
          field_value.update!(value: value)
        end
      end
    end

    flash[:success] = "Changes saved"
    redirect_to inventory_path(@item.inventory), status: :see_other

  rescue ActiveRecord::RecordInvalid => e
    flash[:warning] = e.message
    redirect_back fallback_location: inventory_path(@item.inventory), status: :unprocessable_entity
  end

private

    def field_value_params
      params.require(:field_value).permit(:value, :field_value_ids)
    end
end