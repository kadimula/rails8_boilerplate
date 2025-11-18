class Settings::BaseController < ApplicationController
  layout "sidebar"
  before_action :set_sidebar_type

  private

  def set_sidebar_type
    @sidebar_type = :settings
  end
end
