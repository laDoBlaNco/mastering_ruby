# frozen_string_literal: true

# Struct, Data, and Pattern Matching
# Small records and the shapes inside of them
# struct - data.define - case...in - find by shape - =>

# Struct and Data
Point = Struct.new(:x, :y) # creates a simple class with set data fields. Think struct and instances of structs in Go, etc
Coord = Data.define(:lat, :lng) # immutable, everything by copy

pt = Point.new(3, 4)
p pt
pt.x = 10
p pt.to_a
c = Coord.new(lat: 35.4, lng: 133.0)
p c
p c.with(lat: 0.0) # return a copy with said values

# Pattern matching - think Elixir
def describe(shape) # rubocop:disable Metrics/CyclomaticComplexity,Metrics/MethodLength
  # hash patterns
  case shape
  in { type: :circle, r: }
    "circle, area #{(3.14159 * r * r).round(1)}"
  in { type: :rect, w:, h: } if w == h
    "square of side #{w}"
  in { type: :rect, w:, h: }
    "rect #{w}x#{h}"
  # class and array patterns
  in Point[x, y]
    "point at #{x}, #{y}"
  in [Integer => a, Integer => b]
    "pair #{a}, #{b}"
  in [first, *rest]
    "list from #{first}, #{rest.size} more"
  in nil
    'nothing'
  end
end

puts describe({ type: :circle, r: 2 })
puts describe({ type: :rect, w: 3, h: 3 })
puts describe({ type: :rect, w: 2, h: 5 })
puts describe([1, 2])
puts describe(%w[a b c])
puts describe(Point.new(7, 8))
puts describe(nil)
config = { db: { user: 'admin', port: 5432 } }
config => { db: { user: } } # I think this is pattern matching destructuring like Elixir, variable binding
p user
puts 'port is a number' if config in { db: { port: Integer } }
# so above we see we can match on both patterns and types.
