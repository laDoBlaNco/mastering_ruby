# frozen_string_literal: true

# Open Classes and Metaprogramming
# Code that writes code
# reopening Integer - define_method - method_missing - send

# Any class can be reopened which is why the below actually works - reopening Integer
class Integer
  def minutes = self * 60
  def double = self * 2
end

# Reopening String just adjust a built-in method
class String
  def shout = "#{upcase}!"
end

p 5.minutes
p 21.double
puts 'hello'.shout

# Class Robot demonstrates defining 'method_missing' and 'respond_to_missing'
class Robot
  %w[walk talk wave].each do |action|
    define_method("#{action}!") { "#{name} will #{action}" }
  end

  attr_reader :name

  def initialize(name) = @name = name

  # with method_missing it allows the object to respond to messages matching a specific pattern rather than error
  def method_missing(name, *args)
    if name.to_s.start_with?('can_')
      "#{name} cannot #{name.to_s.delete_prefix('can_')}"
    else
      super
    end
  end

  def respond_to_missing?(name, all = false) = name.to_s.start_with?('can_') || super
end

r = Robot.new('R2')
puts r.walk!
puts r.wave!
puts r.can_fly
p r.respond_to? :can_swim
p r.send :talk!
p(Robot.instance_methods(false).select { it.end_with?('!') })
