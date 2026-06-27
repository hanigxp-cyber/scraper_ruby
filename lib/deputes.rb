require "open-uri"
require "json"
require "openssl"

def get_deputes
  puts "Recuperation des deputes..."
  url = "https://www.nosdeputes.fr/deputes/json"
  data = JSON.parse(URI.open(url, ssl_verify_mode: OpenSSL::SSL::VERIFY_NONE).read)

  results = []
  data["deputes"].each do |d|
    depute = d["depute"]
    first_name = depute["prenom"]
    last_name = depute["nom_de_famille"]
    emails = depute["emails"]
    email = emails&.first&.dig("email") || "Email non trouve"

    results << {
      "first_name" => first_name,
      "last_name" => last_name,
      "email" => email
    }
    puts "#{first_name} #{last_name} => #{email}"
  end
  results
end

get_deputes
