# frozen_string_literal: true

# Iterators and Enumerables
# Loops are just methods with blocks 🤓🤯
# each - times - step - reduce - group_by - lazy - Enumerator

# RUBYIST RARELY WRITE FOR LOOPS. MOSTLY ITS LOOPING YIELD THROUGH BLOCKS
# Methods that yield
(1..3).each { |i| print i, ' ' }
puts
3.times { |i| print i, ' ' }
puts
1.step(10, 3) { |i| print i, ' ' }
puts

# Enumerables - this module give us many additional behaviors (methods) to work with blocks
p (1..10).select(&:odd?) # so ruby select is like js filter
p (1..5).reduce(:*)
p((1..5).inject { |sum, n| sum + n })
p(%w[ant bee cat].each_with_index.map { |w, i| "#{i}: #{w}" })
p((1..6).group_by { |n| n % 3 })
p([3, 1, 2].sort_by { -it })
p((1..4).each_cons(2).to_a)

# lazy, endless 🤯🤯
squares = (1..Float::INFINITY).lazy.map { |n| n * n }
p squares.select(&:even?).first(4)

# in Gemini it referred to Enumerators being returned and passed for chaining.
# This is an example of what an enumerator is
fib = Enumerator.new do |y|
  a = 0
  b = 1
  loop do
    y << a
    a, b = b, a + b
  end
end

p fib.take(10)
p fib.next, fib.next, fib.next
