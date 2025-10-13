class EventsController < ApplicationController
  before_action :set_event, only: %i[ show edit update destroy ]
  before_action :set_promoter, only: %i[ index new create ]

  # GET /events or /events.json
  def index
    @events = @promoter.events
  end

  # GET /events/1 or /events/1.json
  def show
  end

  # GET /events/new
  def new
    @event = @promoter.events.new
  end

  # GET /events/1/edit
  def edit
  end

  # POST /events or /events.json
  def create
    @event = Event.new(event_params)

    respond_to do |format|
      if @event.save
        @event.create_quote!
        format.html { redirect_to promoter_events_path(@promoter), notice: "Event was successfully created." }
        format.json { render :show, status: :created, location: @event }
        format.turbo_stream do
          render turbo_stream: [
            turbo_stream.append("events", partial: "events/event", locals: { event: @event })
          ]
        end
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @event.errors, status: :unprocessable_entity }
      end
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

    def set_promoter
      @promoter = Promoter.find(params.expect(:promoter_id))
    end

    # Only allow a list of trusted parameters through.
    def event_params
      params.expect(event: [ :name, :start_date, :end_date, :attendance_estimate, :promoter_id ])
    end
end
