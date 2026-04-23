# Knights Travails Class
class KnightsTravails
  def initialize
    @visited = []
  end

  def knight_moves(knight_at, end_space)
    queue = [[knight_at]]
    @visited = [knight_at]
    loop do
      return nil if queue.empty?

      current_node = queue.shift
      new_nodes =  []
      valid_moves(current_node.last).each do |node|
        next if @visited.include?(node)

        path = current_node + [node]
        return path if node == end_space

        (new_nodes << path) && (@visited << node)
      end
      queue += new_nodes
    end
  end

  def valid_moves(knight_at)
    directions = [
      [-1, -2], [1, -2], [2, -1], [2, 1], [1, 2], [-1, 2], [-2, 1], [-2, -1]
    ]
    valid_directions = []
    directions.map do |dir|
      is_valid = valid(knight_at, dir)
      valid_directions << is_valid if is_valid
    end
    valid_directions.compact
  end

  def valid(knight_at, dir)
    new_loc = [(knight_at[0] + dir[0]), (knight_at[1] + dir[1])]
    new_loc if new_loc[0].between?(0, 7) && new_loc[1].between?(0, 7)
  end
end
