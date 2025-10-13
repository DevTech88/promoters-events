class EventsController < ApplicationController
  before_action :set_event, only: %i[ show edit update destroy ]
  before_action :set_promoter, only: %i[ index new edit create ]
  before_action :set_events, only: %i[ index create update destroy ]

  # GET /events or /events.json
  def index
  end

  # GET /events/1 or /events/1.json
  def show
  end

  # GET /events/new
  def new
    render(locals: { event: @promoter.events.new })
  end

  # GET /events/1/edit
  def edit
    render(locals: { event: @event, promoter: @promoter })
  end

  # POST /events or /events.json
  def create
    @event = Event.new(event_params)
    if @event.save
      handle_success("Event was successfully created.")
    else
      handle_failure(:new, { event: @event, promoter: @promoter })
    end
  end

  # PATCH/PUT /events/1 or /events/1.json
  def update
    respond_to do |format|
      if @event.update(event_params)
        format.html { redirect_to @event, notice: "Event was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @event }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @event.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /events/1 or /events/1.json
  def destroy
    @event.destroy!

    respond_to do |format|
      format.html { redirect_to events_path, notice: "Event was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_event
      @event = Event.find(params.expect(:id))
    end

    def set_events
      @events = @promoter.events.includes(:quote).order(created_at: :desc)
    end

    def set_promoter
      @promoter = Promoter.find(params.expect(:promoter_id))
    end

    # Only allow a list of trusted parameters through.
    def event_params
      params.require(:event).permit(:name, :start_date, :end_date, :attendance_estimate, :promoter_id)
    end

    def handle_success(message)
      respond_to do |format|
        format.turbo_stream do
          flash.now[:notice] = message
          streams = [
            turbo_stream.prepend("flash-container", partial: "shared/flash"),
            turbo_stream.update("events_table", partial: "events/partials/table", locals: { events: @events })
            # turbo_stream.after("modal", view_context.turbo_stream_action_tag("close_modal"))
          ]
          render turbo_stream: streams
        end
        format.html { redirect_to events_path, notice: message }
      end
    end

    def handle_failure(view, locals = {}, message = nil)
      respond_to do |format|
        format.turbo_stream do
          flash.now[:alert] = message || @event.errors.full_messages.to_sentence
          streams = [
            turbo_stream.replace("flash-container", partial: "shared/flash"),
            turbo_stream.replace("modal_content", partial: "events/partials/form", locals: locals)
          ]
          render turbo_stream: streams, status: :unprocessable_content
        end
        format.html { render view, locals: locals, status: :unprocessable_content }
      end
    end
end
