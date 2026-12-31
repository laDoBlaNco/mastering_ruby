# frozen_string_literal: true

# Procs and Lambdas
# Blocks you can keep
# lambda - closures - proc - >> - curry - &:sym

# threes to call
square = ->(x) { x * x }
p square.call 4
p square.call(5)
p square[6] # that's a weird one

# a closure
def make_counter
  count = 0
  -> { count += 1 }
end

counter = make_counter
counter.call
counter.call
counter[]
# counter.()  # this works but the formatter will change
counter.call
p counter.call

# a proc is lenient with arg number
add = proc { |a, b| (a || 0) + (b || 0) }
p add.call(1)
p add.call(1, 2, 3)
p square.lambda?, add.lambda?

times3 = ->(x) { x * 3 }
plus1 = ->(x) { x + 1 }
both = times3 >> plus1 # interesting syntax for currying x🤔🤓, NOT CURRYING, >> DOES SOMETHING ELSE
p both.call(5)
adder = ->(a, b) { a + b }.curry
p adder[10][5]
p %w[a b].map(&:upcase)
