# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Events", type: :request do
  let(:promoter) { create(:promoter, first_name: "Test", last_name: "Promoter", email: "test@example.com") }
  let(:event) { create(:event, promoter:) }
  let(:valid_attributes) do
    {
      name: "Test Event",
      start_date: Date.today,
      end_date: Date.today + 2,
      attendance_estimate: 1500,
      promoter_id: promoter.id
    }
  end
  let(:invalid_attributes) do
    {
      name: "",
      start_date: Date.current,
      end_date: Date.current + 1,
      attendance_estimate: -100,
      promoter_id: promoter.id
    }
  end
  let(:pricing_service) { instance_double(PricingService, calculate: 3000) }
  let(:pricing_job) { class_double("PricingJob").as_stubbed_const }

  describe "GET /new" do
    it "renders the new template with a new event" do
      get new_promoter_event_path(promoter)
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("New Event")
    end
  end

  describe "POST /create" do
    context "with valid parameters" do
      it "creates a new Event and enqueues PricingJob" do
        allow(pricing_job).to receive(:perform_async).and_return(true)

        expect {
          post promoter_events_path(promoter), params: { event: valid_attributes }, headers: { "Accept" => "text/vnd.turbo-stream.html" }
        }.to change(Event, :count).by(1).and change(Quote, :count).by(1)

        expect(response).to have_http_status(:ok)
        expect(response.body).to include("Event was successfully created.")
        expect(pricing_job).to have_received(:perform_async).with(Event.last.id)
      end
    end

    context "with invalid parameters" do
      it "does not create a new Event and re-renders the new template" do
        expect {
          post promoter_events_path(promoter), params: { event: invalid_attributes }, headers: { "Accept" => "text/vnd.turbo-stream.html" }
        }.not_to change(Event, :count)

        expect(response).to have_http_status(:unprocessable_content)
        expect(response.body).to include("Name can&#39;t be blank")
      end
    end
  end

  describe "GET /edit" do
    it "renders the edit template with the event" do
      get edit_promoter_event_path(event.promoter, event)
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Edit Event")
    end
  end

  describe "PATCH /update" do
    context "with valid parameters" do
      let(:new_attributes) do
        {
          name: "Updated Event",
          attendance_estimate: 2500
        }
      end

      it "updates the requested event and enqueues PricingJob" do
        allow(pricing_job).to receive(:perform_async).and_return(true)

        patch promoter_event_path(event.promoter, event), params: { event: new_attributes }, headers: { "Accept" => "text/vnd.turbo-stream.html" }
        event.reload

        expect(event.name).to eq("Updated Event")
        expect(event.attendance_estimate).to eq(2500)
        expect(response).to have_http_status(:ok)
        expect(response.body).to include("Event was successfully updated.")
        expect(pricing_job).to have_received(:perform_async).with(event.id)
      end
    end

    context "with invalid parameters" do
      it "does not update the event and re-renders the edit template" do
        patch promoter_event_path(event.promoter, event), params: { event: invalid_attributes }, headers: { "Accept" => "text/vnd.turbo-stream.html" }
        event.reload

        expect(event.name).not_to eq("")
        expect(response).to have_http_status(:unprocessable_content)
        expect(response.body).to include("Name can&#39;t be blank")
      end
    end
  end
end
