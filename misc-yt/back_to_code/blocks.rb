# frozen_string_literal: true

# Blocks
# Code you hand to a method
# yield - block arguments - block_given? - do ... end - it

# yield twice
def twice
  yield
  yield
end

def once()end
twice { puts 'hi' }
once { puts 'bye' } # so this is ignored since I didn't use 'yield' or '&block'?

def around(name)
  puts "--> #{name}"
  result = yield(name.length)
  puts "<-- #{result}"
  result
end

around('ruby') { |n| n * 10 } # yield passes a value

def maybe
  return 'no block' unless block_given?

  yield
end
p maybe
p(maybe { 'a block' })

[1, 2, 3].each { |x| print x * 2, ' ' }
puts
p([1, 2, 3].map { it + 100 })
