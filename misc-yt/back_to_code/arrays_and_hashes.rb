# frozen_string_literal: true

# Two collections that do almost everything
#
# Array - Hash - ranges - %w - destructuring - tally

# Arrays
nums = [5, 3, 8, 1, 9, 2]
p nums.first, nums.last
p nums.sort
p nums.max, nums.min, nums.sum
# blocks and &:even? - similar to JS callbacks, or creating Procs and passing implciit blocks
p nums.select(&:even?)
p(nums.map { |n| n * n })
p nums.each_slice(2).to_a
p(nums.partition { |n| n > 4 })
# << (append) and push
nums << 7
nums.push(4)
p nums.size
p nums
# a range slice (.. inclusive and ... exclusive)
p nums[1..3]
p nums.take(2) + nums.drop(6) # take and drop from front of array and use '+' to concat arrays
p [1, [2, [3, [4]]]].flatten
p %w[apple banana cherry] # word list - I remember these from before
p [1, 2, 3].zip(%w[a b c])
a, b, *rest = nums
p a, b, rest
puts
puts

# Hashes
ages = { 'Ada' => 36, 'Alan' => 41 }
person = { name: 'Matz', lang: 'Ruby', year: 1993 } # symbol keys, similar to elixir

p person
p person[:name]
p ages['Ada']
person[:city] = 'Matsue'
p person.keys
p person.fetch(:year) # fetch and with a default
p person.fetch(:age, 'unknown')

# each pair is passed
person.each do |key, value|
  puts "#{key}: #{value}"
end

counts = Hash.new(0)
'mississippi'.each_char { |c| counts[c] += 1 }
p counts
p(counts.max_by { |_, n| n })
p(ages.transform_values { |v| v + 1 })
p(ages.select { |_, v| v > 40 })
p %w[a b a c a].tally
