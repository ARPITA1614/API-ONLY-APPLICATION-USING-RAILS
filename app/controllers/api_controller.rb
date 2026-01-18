class ApiController < ApplicationController
  before_action :authenticate_user!               #only signedin users are allowed to create company

  rescue_from CanCan::AccessDenied do |exception|
    render json: {warning: exception, status: 'authorization_failed'} 
  end
end