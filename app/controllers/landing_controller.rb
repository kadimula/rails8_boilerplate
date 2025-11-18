# frozen_string_literal: true

class LandingController < ApplicationController
  allow_unauthenticated_access only: %i[index]

  def index
    redirect_to dashboard_path if authenticated?
  end
end
