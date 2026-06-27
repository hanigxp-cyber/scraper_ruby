require "nokogiri"
require "net/http"
require "openssl"

BASE_URL = "https://www.annuaire-administration.com"

def fetch(url)
  uri = URI(url)
  http = Net::HTTP.new(uri.host, uri.port)
  http.use_ssl = true
  http.verify_mode = OpenSSL::SSL::VERIFY_NONE
  response = http.get(uri.request_uri, "User-Agent" => "Mozilla/5.0")
  Nokogiri::HTML(response.body)
end

def get_townhall_email(url)
  puts "Scraping #{url}..."
  doc = fetch(url)
  email = doc.css("a[href^='mailto:']").first
  email ? email.text.strip : "Email non trouve"
rescue => e
  "Erreur: #{e.message}"
end

def get_townhall_urls
  puts "Recuperation des mairies..."
  doc = fetch("#{BASE_URL}/mairie/departement/val-d-oise.html")
  doc.css("a[href*='mairie/']")
     .map { |a| a["href"].to_s }
     .map { |h| h.start_with?("http") ? h : "#{BASE_URL}#{h}" }
     .uniq
rescue => e
  puts "Erreur: #{e.message}"
  []
end

def get_all_emails
  results = []
  get_townhall_urls.first(10).each do |url|
    ville = url.split("/").last.gsub(".html", "")
    email = get_townhall_email(url)
    results << { ville => email }
    puts "#{ville} => #{email}"
  end
  results
end

get_all_emails
