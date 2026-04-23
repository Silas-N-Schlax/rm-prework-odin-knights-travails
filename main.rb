require_relative 'lib/knights_travails'

knight = KnightsTravails.new
p knight.knight_moves([0, 0], [3, 3])

p knight.knight_moves([0, 0], [7, 7])

p knight.knight_moves([6, 6], [0, 0])
