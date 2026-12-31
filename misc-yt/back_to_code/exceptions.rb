# frozen_string_literal: true

# Exceptions
# raise, rescue, ensure, retry
# custom errors - rescue => e - else - ensure - retry - rescue modifier

# a custom error is just a subclass of standard error, as expected
class InsufficientFunds < StandardError
  def initialize(need)
    super("need $#{need} more")
  end
end

def withdraw(balance, amount)
  raise ArgumentError, 'amount must be positive' if amount <= 0
  raise InsufficientFunds.new(amount - balance) if amount > balance # rubocop:disable Style/RaiseArgs

  balance - amount
end

# rescue => e - seems like a try-catch block
begin
  withdraw(100, 150)
rescue InsufficientFunds => e
  puts "Declined: #{e.message}"
end

begin
  withdraw(100, -5)
rescue ArgumentError, TypeError => e
  puts "#{e.class}: #{e.message}"
else
  puts 'never printed'
ensure # here's the finally branch of the block - try..catch..finally
  puts 'ensure always runs'
end

attempts = 0
begin
  attempts += 1
  raise 'flaky network' if attempts < 3

  puts "succeeded after #{attempts} tries"
rescue StandardError
  retry # retry for flaky circumstances - similar to "flaky tests" in Playwright or "flaky networks"
end

value = Integer('42x') rescue -1 # rubocop:disable Style/RescueModifier
# looks like we can use rescue to give a default value as well rather than errorp value
p value
