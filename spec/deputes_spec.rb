require "spec_helper"
require_relative "../lib/deputes"

RSpec.describe "Deputes Scraper" do
  let(:deputes) { get_deputes }

  it "retourne un array non vide" do
    expect(deputes).to be_an(Array)
    expect(deputes.length).to be > 100
  end

  it "contient les bonnes cles" do
    depute = deputes.first
    expect(depute).to have_key("first_name")
    expect(depute).to have_key("last_name")
    expect(depute).to have_key("email")
  end
end
