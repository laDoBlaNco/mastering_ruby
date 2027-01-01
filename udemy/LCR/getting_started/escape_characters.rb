# frozen_string_literal: true

# escape characters escape or avoid the normal behavior of a string
puts "some text\nmore text"
puts "\tOnce upon a time"
puts
puts "Juliet said \"Goodbye\" to Romeo" # rubocop:disable Style/StringLiterals
puts 'Juliet said "Goodbye" to Romeo'
puts "Juliet said 'Goodbye' to Romeo"
