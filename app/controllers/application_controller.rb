class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  rescue_from ActiveRecord::RecordInvalid, with: :unprocessable_entity

  private

  def unprocessable_entity(exception)
    @resource = exception.record
    render :form, status: :unprocessable_entity
  end
end
