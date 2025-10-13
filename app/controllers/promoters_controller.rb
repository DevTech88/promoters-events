class PromotersController < ApplicationController
  before_action :set_promoters, only: %i[ index create update destroy ]
  before_action :set_promoter, only: %i[ show edit update destroy ]

  # GET /promoters or /promoters.json
  def index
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

    if @promoter.save
      redirect_to promoters_path, notice: "Promoter was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /promoters/1 or /promoters/1.json
  def update
    if @promoter.update(promoter_params)
      redirect_to promoters_path, notice: "Promoter was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /promoters/1 or /promoters/1.json
  def destroy
    @promoter.destroy!

    respond_to do |format|
      format.html { redirect_to promoters_path, notice: "Promoter was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
      format.turbo_stream { render turbo_stream: turbo_stream.replace("promoters_table", partial: "promoters/partials/table", locals: { promoters: @promoters }) }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_promoter
      @promoter = Promoter.find(params.expect(:id))
    end

    def set_promoters
      @promoters = Promoter.all.order(created_at: :desc)
    end

    # Only allow a list of trusted parameters through.
    def promoter_params
      params.expect(promoter: [ :first_name, :last_name, :email ])
    end
end
