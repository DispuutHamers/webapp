class ApiKeysController < ApplicationController
  before_action :ilid?
  before_action :user, only: %i[index show]
  before_action :correct_user?, only: %i[show]

  def index
    breadcrumb 'Leden', :users_path
    breadcrumb @user.name, user_path(@user)
    breadcrumb 'Update', edit_user_path(@user)
    breadcrumb 'API-sleutels', user_api_keys_path(@user)

    render 'users/settings/api_keys'
  end

  def create
    ApiKey.create(user: current_user, name: api_key_params[:name])
    redirect_back_or_to user_api_keys_path(current_user)
  end

  def show
    k = ApiKey.find_by_id!(params[:id])
    @rawkey = k.key

    breadcrumb 'Leden', :users_path
    breadcrumb @user.name, user_path(@user)
    breadcrumb 'Update', edit_user_path(@user)
    breadcrumb 'API-sleutels', user_api_keys_path(@user)
    breadcrumb @rawkey, api_key_path(k)
  end

  def destroy
    key = ApiKey.find_by_id!(params[:id])
    delete_object(key)
  end

  private

  def user
    @user ||= User.find(params[:user_id])
  end

  def correct_user?
    redirect_to root_url, notice: 'Niet genoeg access bitch' unless current_user == ApiKey.find_by_id!(params[:id]).user || current_user.admin?
  end
end
