# frozen_string_literal: true

# When Ruby says no
# Errors found while running, and one found before
# NoMethodError - NameError - TypeError - ArgumentError - SyntaxError

# Ruby is dynamics, most errors appear only during runtime
users = { 'ada' => 'Ada Lovelace' }

def initials(name)
  name.split.map { |w| w[0] }.join
end

# missing key becomes an NoMethodError
puts initials(users['ada'])
# puts initials(users['bob']) # undefined method split for nil

# a type in a name becomes a NameError
message = 'Ruby 4.1.0' # rubocop:disable Lint/UselessAssignment
# puts mesage.upcase

# No implicit convertings. Trying to turn an int to a string is a TypeError
count = 3 # rubocop:disable Lint/UselessAssignment
# puts 'You have ' + count + ' messages.'

# wrong number of arguments is an ArgumentError
def area(w, h)
  w * h
end

puts area(3,4)
# puts area(5)

# one type of error is caught  before anything, compilation error before bytecode can be executed
# def greet(name)
#   if name.empty?
#     'Hello, Stranger'
#   else
#     "Hello, #{name}"
# end

# puts greet('Ada')
