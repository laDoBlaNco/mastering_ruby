# frozen_string_literal: true

# Classes and objects
# State inside, messages outside
# class - initialize - @ivars - attr_reader - @@class vars - self

class Account # rubocop:disable Style/Documentation
  attr_reader :owner, :balance # attr_reader - like getter and setter permission

  @@count = 0 # class variable # rubocop:disable Style/ClassVars

  # initialize method
  def initialize(owner, balance = 0)
    @owner = owner
    @balance = balance
    @@count += 1 # rubocop:disable Style/ClassVars
  end

  # returns self for chaining
  def deposit(amount)
    @balance += amount
    self
  end

  def to_s = "#{owner}: $#{balance}"

  # a class method
  def self.count = @@count
end

a = Account.new('Ada', 100)
b = Account.new('Matz')
a.deposit(50).deposit(25)
b.deposit(10)
puts a
puts b
p Account.count
p a.instance_variables
p a.respond_to? :balance
