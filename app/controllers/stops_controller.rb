class StopsController < ApplicationController
  before_action :set_stop, only: %i[ show edit update destroy ]

  # GET /stops or /stops.json
  def index
    @stops = Stop.all
    # If this is a Turbo Frame request for the stops frame, render just the list partial
    if request.headers["Turbo-Frame"].present? || request.headers["Turbo-Frame".downcase].present?
      render partial: "list", locals: { stops: @stops }
      return
    end
  end

  # GET /stops/1 or /stops/1.json
  def show
    # If requested inside a Turbo Frame, return a turbo-frame element with the same id
    if request.headers["Turbo-Frame"].present? || request.headers["turbo-frame"].present?
      render partial: 'frame_show', locals: { stop: @stop }
      return
    end
  end

  # GET /stops/new
  def new
    @stop = Stop.new
  end

  # GET /stops/1/edit
  def edit
  end

  # POST /stops or /stops.json
  def create
    @stop = Stop.new(stop_params)

    respond_to do |format|
      if @stop.save
        format.html { redirect_to @stop, notice: "Stop was successfully created." }
        format.json { render :show, status: :created, location: @stop }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @stop.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /stops/1 or /stops/1.json
  def update
    respond_to do |format|
      if @stop.update(stop_params)
        format.html { redirect_to @stop, notice: "Stop was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @stop }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @stop.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /stops/1 or /stops/1.json
  def destroy
    @stop.destroy!

    respond_to do |format|
      format.html { redirect_to stops_path, notice: "Stop was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_stop
  @stop = Stop.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def stop_params
  params.require(:stop).permit(:id_parada, :id_nucleo, :id_zona, :nombre, :latitud, :longitud, :id_municipio, :municipio, :nucleo)
    end
end
