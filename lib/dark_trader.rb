require "open-uri"
require "json"

def get_crypto_prices
  puts "Connexion à l'API..."
  url = "https://api.coinlore.net/api/tickers/?start=0&limit=100"
  data = JSON.parse(URI.open(url).read)

  cryptos = []

  data["data"].each do |coin|
    name = coin["symbol"]
    price = coin["price_usd"].to_f
    cryptos << { name => price }
    puts "#{name} => $#{price}"
  end

  cryptos
end

get_crypto_prices
