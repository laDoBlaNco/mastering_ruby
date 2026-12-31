# frozen_string_literal: true

# even numbers, even nil, even classes

p 3.class
p 3.class.superclass
p 3.methods.include? :+ # operators are messages
p 3.+(4)
p 3.send(:*, 5)
p nil.to_a
p true & false
p Integer.class # classes are objects as well
p Class.superclass
p :hello.equal?(:hello) # one symbol, two strings
p 'a'.equal?('a')
p 5.respond_to? :times
