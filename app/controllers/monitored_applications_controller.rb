class MonitoredApplicationsController < ApplicationController
  before_action :set_monitored_application, only: [:show, :edit, :update, :destroy]

  def index
    @resources = MonitoredApplication.all
  end

  def show
  end

  def new
    @resource = MonitoredApplication.new
    render :form
  end

  def create
    @resource = MonitoredApplication.create!(monitored_application_params)
    redirect_to @resource
  end

  def edit
    render :form
  end

  def update
    @resource.update!(monitored_application_params)
    redirect_to @resource
  end

  def destroy
    @resource.destroy!
    redirect_to root_path, status: :see_other
  end

  private

  def monitored_application_params
    params.expect!(monitored_application: [:name, :url, :http_method, :email])
  end

  def set_monitored_application
    @resource = MonitoredApplication.find(params[:id])
  end
end
