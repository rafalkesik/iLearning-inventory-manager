class UsersController < ApplicationController
  before_action :verify_admin
  before_action :verify_users_selected, only: %i[bulk_destroy bulk_promote bulk_downgrade]

  def index
    @users = User.all.order(:created_at).paginate(page: params[:page])
  end

  def show
    id = params[:id]
    @user = User.find(id)
  end

  def bulk_destroy
    User.where(id: params[:user_ids]).destroy_all

    flash[:success] = "Users destroyed successfully"
    redirect_to users_path, status: :see_other
  end

  def bulk_promote
    User.where(id: params[:user_ids]).update_all(admin: :true)

    flash[:success] = "Users successfully promoted to admin role"
    redirect_to users_path, status: :see_other
  end

  def bulk_downgrade
    User.where(id: params[:user_ids]).update_all(admin: :false)

    flash[:success] = "Users successfully stripped of admin role"
    redirect_to users_path, status: :see_other
  end

  def salesforce_account
    @response_body = Salesforce::AccountCreator.new(
      @user, salesforce_params
    ).call

    puts "SALESFORCE API RESPONSE:"
    puts @response_body

    if @response_body['success'] === true
      flash[:success] = "Submition successful"
      redirect_to root_path, status: :see_other
    else
      flash[:warning] = "Something went wrong. Please try again."
      redirect_to user_path(current_user), status: :see_other
    end
  end

  private

    def verify_admin
      return if current_user&.admin
      redirect_to root_path, status: :see_other
    end
   
    def verify_users_selected
      return if params[:user_ids].present?
      redirect_to users_path, alert: "No users selected", status: :see_other
    end

    def salesforce_params
      params.require(:salesforce).permit(:first_name, :last_name, :company, :email)
    end
end