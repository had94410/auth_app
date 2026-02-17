class ApplicationController < ActionController::Base
  respond_to :html, :json
end

def after_sign_in_path_for(resource)
  root_path
end

def after_sign_up_path_for(resource)
  root_path
end