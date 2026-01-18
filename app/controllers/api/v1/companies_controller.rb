class Api::V1::CompaniesController < ApiController
  load_and_authorize_resource   #check kaun sa user hai
  before_action :set_company, only: [:show, :update, :destroy]

  def index
    @company= Company.accessible_by(current_ability)    # for pundit gem use policies for cancan use ability
    # @companies=Company.all  #list all companies no matter which user has created companies
    # @companies=current_user.companies
    render json: @companies, status: :ok
  end

  def show
    render json: @company, status: :ok
  end

  def create
    @company=Company.new(company_params)
    # @company=current_user.companies.new(company_params)
    if @company.save
      render json: @company, status: :ok
    else
      render json: {data: @company.errors.full_messages, status: "failed"}, status: :unprocessible_entity      
    end
    end

    def update
      if @company.update(company_params)
      render json: @company, status: :ok
    else
      render json: {data: @company.errors.full_messages, status: "failed"}, status: :unprocessible_entity      
    end
    end

    def destroy
      if @company.destroy
        render json: { data: "Comapny deleted successfully", status: "success"}, status: :ok
      else
        render json: { data: "Something went wrong", status: "failed" }
      end
    end

  private
  def set_company
     @company=Company.find(params[:id]) # find from entire company
    # @company=current_user.companies.find(params[:id]) # find from only current signed user company
    # what if u try to access company of other user=>
  rescue ActiveRecord::RecordNotFound => error
    render json: error.message, status: :unauthorized
  end

  def company_params
    params.require(:company).permit(:name, :address, :established_year, :user_id)
  end
end