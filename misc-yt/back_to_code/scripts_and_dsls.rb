# frozen_string_literal: true

# Scripts and DSLs
# From one-line scripts to Rails
# gets - instance_eval - blocks as languages - Rails - RSpec

# A small script - where Ruby began
print 'What is your name? '
name = gets.chomp
print 'How many starts? '
n = gets.to_i
puts "Hello, #{name}!"
puts '*' * n
puts name.chars.sort.join

# A tiny DSL - blocks and optional brackets make it easy to create little languages inside Ruby
class Recipe
  def self.build(name, &block)
    r = new(name)
    r.instance_eval(&block)
    r
  end

  def initialize(name)
    @name = name
    @steps = []
  end

  def step(text) = @steps << text
  def serves(n) = @serves = n # rubocop:disable Naming/MethodParameterName

  def to_s
    lines = @steps.each_with_index.map { |s, i| "  #{i + 1}. #{s}" }
    "#{@name} (serves #{@serves})\n" + lines.join("\n")
  end
end

tea = Recipe.build('Green tea') do
  serves 2
  step 'boil water'
  step 'cool to 80C'
  step 'steep 2 miniutes'
end

puts tea
