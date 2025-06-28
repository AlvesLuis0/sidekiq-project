class MonitoredApplicationsController < ApplicationController
  before_action :set_monitored_application, only: [:show, :edit, :update, :destroy]

  def index
    @monitored_applications = MonitoredApplication.all
  end

  def show
  end

  def new
    @monitored_application = MonitoredApplication.new
  end

  def create
    @monitored_application = MonitoredApplication.create!(monitored_application_params)
    redirect_to @monitored_application, status: :created
  end

  def edit
  end

  def update
    @monitored_application.update!(monitored_application_params)
    redirect_to @monitored_application
  end

  def destroy
    @monitored_application.destroy!
    redirect_to root_path, status: :see_other
  end

  private

  def monitored_application_params
    params.expect!(monitored_application: [:name, :url, :http_method, :email])
  end

  def set_monitored_application
    @monitored_application = MonitoredApplication.find(params[:id])
  end
end
