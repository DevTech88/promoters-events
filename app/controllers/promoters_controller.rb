class PromotersController < ApplicationController
  before_action :set_promoters, only: %i[ index create update destroy ]
  before_action :set_promoter, only: %i[ show edit update destroy ]

  def index
  end

  def show
    render :show, locals: { events: @promoter.events.includes(:quote) }
  end

  def new
    @promoter = Promoter.new
  end

  def edit
  end

  def create
    @promoter = Promoter.new(promoter_params)

    if @promoter.save
      redirect_to promoters_path, notice: "Promoter was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @promoter.update(promoter_params)
      redirect_to promoters_path, notice: "Promoter was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @promoter.events.exists?
      handle_failure(:show, { promoter: @promoter, events: @promoter.events.includes(:quote) }, "Cannot delete promoter with existing events.")
      return
    end

    @promoter.destroy!
    handle_success("Promoter was successfully deleted.")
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
    params.require(:promoter).permit(:first_name, :last_name, :email)
  end

  def handle_success(message)
    respond_to do |format|
      format.turbo_stream do
        flash.now[:notice] = message
        streams = [
          turbo_stream.prepend("flash-container", partial: "shared/flash"),
          turbo_stream.update("promoters_table", partial: "promoters/partials/table", locals: { promoters: @promoters })
        ]
        render turbo_stream: streams
      end
      format.html { redirect_to promoters_path, notice: message }
    end
  end

  def handle_failure(view, locals = {}, message = nil)
    respond_to do |format|
      format.turbo_stream do
        flash.now[:alert] = message || @promoter.errors.full_messages.to_sentence
        streams = [
          turbo_stream.replace("flash-container", partial: "shared/flash"),
          turbo_stream.replace("promoters_table", partial: "promoters/partials/table", locals: locals)
        ]
        render turbo_stream: streams, status: :unprocessable_content
      end
      format.html { render view, locals: locals, status: :unprocessable_content }
    end
  end
end
