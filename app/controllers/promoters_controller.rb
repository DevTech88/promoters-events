class PromotersController < ApplicationController
  before_action :set_promoter, only: %i[ show edit update destroy ]

  # GET /promoters or /promoters.json
  def index
    @promoters = Promoter.all.order(created_at: :desc)
  end

  # GET /promoters/1 or /promoters/1.json
  def show
    render :show, locals: { events: @promoter.events.includes(:quote) }
  end

  # GET /promoters/new
  def new
    @promoter = Promoter.new
  end

  # GET /promoters/1/edit
  def edit
  end

  # POST /promoters or /promoters.json
  def create
    @promoter = Promoter.new(promoter_params)

    respond_to do |format|
      if @promoter.save
        format.html { redirect_to @promoter, notice: "Promoter was successfully created." }
        format.json { render :show, status: :created, location: @promoter }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @promoter.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /promoters/1 or /promoters/1.json
  def update
    respond_to do |format|
      if @promoter.update(promoter_params)
        format.html { redirect_to @promoter, notice: "Promoter was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @promoter }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @promoter.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /promoters/1 or /promoters/1.json
  def destroy
    @promoter.destroy!

    respond_to do |format|
      format.html { redirect_to promoters_path, notice: "Promoter was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_promoter
      @promoter = Promoter.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def promoter_params
      params.expect(promoter: [ :first_name, :last_name, :email ])
    end
end
