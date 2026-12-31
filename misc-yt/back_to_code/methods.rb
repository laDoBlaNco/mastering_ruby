# frozen_string_literal: true

# def, defaults, keywords and the last value implicitly returned
# keyword arguments - splats - ? and ! - endless def

# default - keywords
def greet(name = 'wrold', punct: '!')
  "Hello, #{name}#{punct}"
end

# *splat collects any number of args into an array, endless def - (like Elixir's ",do: " ) note '=' sign
def total(*nums)
  nums.sum
end

# **rest collects extra keywords into a hash
def describe(name, age:, **rest)
  "#{name} (#{age}) #{rest}"
end

# ? for yes or no, predicate functions
def empty?(list) = list.size.zero?

# ! changes in place - functions that mutate
def shout!(str)
  str.upcase!
  str
end

puts greet
puts greet('Matz', punct: '?')
puts total(1, 2, 3, 4)
puts describe('Ada', age: 36, city: 'London')
p empty?([])
word = +'hi'
shout!(word)
p word
