class User < ApplicationRecord
    include Devise::JWT::RevocationStrategies::JTIMatcher

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :jwt_authenticatable, jwt_revocation_strategy: self

  has_many :companies

  # before_create :set_user_role

  attribute :role, :string, default: "admin"

  ROLES= %w{ super_admin admin manager editor collaborator}

  def jwt_payload
    super
  end
  # separate instance for each user =>

  # def super_admin?
  #   role=="super_admin"
  # end

  # def admin?
  #   role=="admin"
  # end

  # def manager?
  #   role== "manager"
  # end

  # def editor?
  #   role== "editor"
  # end

  # def collaborator?
  #   role== "collaborator"
  # end

  # meta programming =>
  ROLES.each do |role_name|
    define_method "#{role_name}?" do
    role==role_name   # ftechig value then can skip self
    end
  end

  # def set_user_role
  #   self.role="admin"  # if self is not mentioned then null value will be at role attribute
  # end
end
