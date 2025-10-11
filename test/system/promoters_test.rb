require "application_system_test_case"

class PromotersTest < ApplicationSystemTestCase
  setup do
    @promoter = promoters(:one)
  end

  test "visiting the index" do
    visit promoters_url
    assert_selector "h1", text: "Promoters"
  end

  test "should create promoter" do
    visit promoters_url
    click_on "New promoter"

    fill_in "Email", with: @promoter.email
    fill_in "First name", with: @promoter.first_name
    fill_in "Last name", with: @promoter.last_name
    click_on "Create Promoter"

    assert_text "Promoter was successfully created"
    click_on "Back"
  end

  test "should update Promoter" do
    visit promoter_url(@promoter)
    click_on "Edit this promoter", match: :first

    fill_in "Email", with: @promoter.email
    fill_in "First name", with: @promoter.first_name
    fill_in "Last name", with: @promoter.last_name
    click_on "Update Promoter"

    assert_text "Promoter was successfully updated"
    click_on "Back"
  end

  test "should destroy Promoter" do
    visit promoter_url(@promoter)
    click_on "Destroy this promoter", match: :first

    assert_text "Promoter was successfully destroyed"
  end
end
