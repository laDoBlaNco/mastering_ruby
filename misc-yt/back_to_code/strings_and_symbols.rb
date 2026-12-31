# frozen_string_literal: true

# Text you can change, names that never do
#
# methods - format - regular expressions - symbols - freeze

str = 'Ruby is fun!'
# string methods
puts str.length
puts str.upcase
puts str.sub 'fun', 'joy'
puts str.split.inspect
puts str[0, 4]
puts str.count 'aeiou'
puts str.start_with? 'Ruby'
puts format('%-6str|%5.1f', 'pi', 3.14159) # can format with '%', but ruby favors 'format' # rubocop:disable Style/FormatStringToken
puts 'ha' * 3
two = "line one\nline two"
puts two.lines.size
puts str =~ /is/ # built-in regular expressions
puts str.gsub(/[aeiou]/) { |v| v.upcase } # rubocop:disable Style/SymbolProc
puts str

# symbols - the name written with ':'. Same name is the same symbol is always the same object, great for hash keys
sym = :status
p sym, sym.to_s, 'ok'.to_sym
p :ready.equal? :ready
frozen = 'fixed' # freeze makes any object readonly. we freeze strings with the 'frozen_string_literal: true' at the top of the file.
p frozen.frozen?
