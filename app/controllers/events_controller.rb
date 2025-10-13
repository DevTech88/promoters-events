class EventsController < ApplicationController
  before_action :set_event, only: %i[ show edit update destroy ]
  before_action :set_promoter, only: %i[ index new edit create update destroy ]
  before_action :set_events, only: %i[ index create update destroy ]

  def index
  end

  def show
  end

  def new
    render(locals: { event: @promoter.events.new })
  end

  def edit
    render(locals: { event: @event })
  end

  def create
    @event = Event.new(event_params)
    if @event.save
      @event.create_quote!
      PricingJob.perform_async(@event.id)
      handle_success("Event was successfully created.")
    else
      handle_failure(:new, { event: @event })
    end
  end

  def update
    if @event.update(event_params)
      PricingJob.perform_async(@event.id)
      handle_success("Event was successfully updated.")
    else
      handle_failure(:edit, { event: @event })
    end
  end

  def destroy
    @event.destroy
    handle_success("Event was successfully deleted.")
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_event
      @event = Event.find(params[:id])
    end

    def set_events
      @events = @promoter.events.includes(:quote).order(created_at: :desc)
    end

    def set_promoter
      @promoter = Promoter.find(params[:promoter_id])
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
            turbo_stream.update("events_table", partial: "events/partials/table", locals: { events: @events }),
            turbo_stream.after("modal", view_context.turbo_stream_action_tag("close_modal"))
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
