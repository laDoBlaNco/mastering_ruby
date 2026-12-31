# frozen_string_literal: true

# Conditions that read like English

temp = 22

if temp > 30 # if - elsif - else
  puts 'hot'
elsif temp > 15
  puts 'mild'
else
  puts 'cold'
end

puts 'wear a coat' unless temp > 15 # modifiers, think of the as reversed or modified conditionals
puts 'nice day' if temp.between? 18, 25

grade = case 87 # ruby case returns a value as its an expression not a statement
        when 90.. then 'A' # uses strict ===
        when 80...90 then 'B'
        else 'C'
        end
puts grade

i = 0
while i < 3 # loops
  print i, ' '
  i += 1
end
puts
i -= 1 until i == 0
for n in 1..3
  print n * 10, ' '
end
puts
status = temp > 20 ? 'warm' : 'cool'
puts status
