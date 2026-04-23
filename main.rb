require_relative 'lib/knights_travails'

knight = KnightsTravails.new
# path = knight.knight_moves([0, 0], [3, 3])

# path = knight.knight_moves([0, 0], [7, 7])

path = knight.knight_moves([3, 3], [4, 3])

puts "You made it in #{path.length - 1} moves! Here is your path:"
path.each { |pair| print "#{pair}\n" }
