class ApplicationController < ActionController::Base
  # Support modern browsers.
  # allow_browser versions: :modern

  #Support CLI and external clients.
  protect_from_forgery with: :null_session
end



