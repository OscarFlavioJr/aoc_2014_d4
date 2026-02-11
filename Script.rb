require 'digest'

secret_key = "ckczppom"
number = 1

loop do
    hash = Digest::MD5.hexdigest(secret_key + number.to_s)

    if hash.start_with?("000000")
        puts "Número encontrado: #{number}"
        puts "Hash: #{hash}"
        break
    end

    number += 1
end