require "spec_helper"
require_relative "../lib/dark_trader"

RSpec.describe "Dark Trader" do
  let(:cryptos) { get_crypto_prices }

  it "retourne un array non vide" do
    expect(cryptos).to be_an(Array)
    expect(cryptos.length).to be > 0
  end

  it "contient des cryptos connues" do
    keys = cryptos.map { |h| h.keys.first }
    expect(keys).to include("BTC")
    expect(keys).to include("ETH")
  end

  it "les prix sont des nombres positifs" do
    cryptos.each do |crypto|
      expect(crypto.values.first).to be_a(Float)
      expect(crypto.values.first).to be >= 0
    end
  end
end
