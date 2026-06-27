require "spec_helper"
require_relative "../lib/mairie"

RSpec.describe "Mairie Scraper" do
  it "retourne un array non vide" do
    urls = get_townhall_urls
    expect(urls).to be_an(Array)
    expect(urls.length).to be > 0
  end

  it "recupere un email depuis une page mairie" do
    email = get_townhall_email("https://www.annuaire-administration.com/mairie/ableiges-95450.html")
    expect(email).to include("@")
  end
end
