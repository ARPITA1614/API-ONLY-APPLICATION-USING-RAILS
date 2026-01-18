# frozen_string_literal: true

class Ability
  include CanCan::Ability

  def initialize(user)
      # return unless user.admin?   #check all company wheather he made or not
      # can :read, :all

      if user.super_admin?
        can :manage, :all   # CRUD
      elsif user.admin?
        # can :read, Company, user_id: user.id
        # can :update, Company, user_id: user.id
        # can [:read, :update], Company, user_id: user.id
        can [ :read, :update ], Company, user: user

      end
  end
end
