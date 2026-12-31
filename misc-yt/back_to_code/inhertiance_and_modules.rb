# frozen_string_literal: true

# Inheritance and Modules
# One superclass, any number of mixins
# subclasses - super - include - ancestors - Comparable - Enumerable

# a module (namespaces and mixins - not exactly interfaces, but similar)
module Greet
  def hello = "Hi, I am #{name}"
end

class Animal # rubocop:disable Style/Documentation
  attr_reader :name

  def initialize(name) = @name = name
  def speak = '...'
  def intro = "#{name} says #{speak}"
end

# include greet in subclass
class Dog < Animal
  include Greet
  def speak = 'Woof'
end

class Puppy < Dog # rubocop:disable Style/Documentation
  def speak = super + '!' # rubocop:disable Style/StringConcatenation
end

rex = Dog.new('Rex')
bit = Puppy.new('Bit')
puts rex.intro
puts bit.intro
puts bit.hello
p Puppy.ancestors.take(5)
p bit.is_a? Animal

# Mixins - modules can also had a receiver a whole family of methods

class Version # rubocop:disable Style/Documentation
  include Comparable # include built-in module Comparable
  attr_reader :major, :minor

  def initialize(str)
    @major, @minor = str.split('.').map(&:to_i)
  end

  # <=> is ALL it needs 🤯
  def <=>(other) = [major, minor] <=> [other.major, other.minor]
  def to_s = "#{major}.#{minor}"
end

class Playlist # rubocop:disable Style/Documentation
  include Enumerable
  def initialize(*songs) = @songs = songs

  def each(&block)
    @songs.each(&block)
    self
  end
end

v1 = Version.new('3.4')
v2 = Version.new('2.7')
p v1 > v2
puts [v1, v2, Version.new('3.0')].sort.join(', ')
p v2.between?(Version.new('2.0'), v1)

list = Playlist.new('Blue', 'Ayo', 'Clay')
p list.sort
p list.map(&:upcase)
p(list.select { it.length > 3 })
p list.include?('Ayo')
p list.min_by(&:length)
