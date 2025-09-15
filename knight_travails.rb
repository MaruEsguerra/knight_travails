class KnightsTravails
  KNIGHT_MOVES = [
    [-2, -1], [-2, 1], [-1, -2], [-1, 2], [1, -2], [1, 2], [2, -1], [2, 1]
].freeze

  def initialize
    @board_size = 8
  end

  def knight_moves(start, finish)
    # Validate coordinates
    return nil unless valid_position?(start) && valid_position?(finish)

    # Check if already at finish
    return [start] if start == finish

    # BFS for shortest path
    path = bfs_shortest_path(start, finish)

    # Display result
    display_result(start, finish, path)

    path
  end

  private

  # BFS implementation
  def bfs_shortest_path(start, finish)
    # Queue stores: [current_position, path_to_current_position]
    queue = [[start, [start]]]

    # Keep track of visited positions
    visited = Set.new([start])

    until queue.empty?
      current_pos, path = queue.shift

      # Try all possible moves from current position
      get_valid_moves(current_pos).each do |next_pos|
        next if visited.include?(next_pos)

        # Create new path, including current move
        new_path = path + [next_pos]

        # Check if we reached finish
        return new_path if next_pos == finish

        # Add position to queue for further exploration
        queue << [next_pos, new_path]
        visited.add(next_pos)
      end
    end

    nil
  end

  def get_valid_moves(position)
    x, y = position
    valid_moves = []

    # Try each possible knight move
    KNIGHT_MOVES.each do |dx, dy|
      new_x = x + dx
      new_y = y + dy
      new_position = [new_x, new_y]

      # Only add if position within board
      valid_moves << new_position if valid_position?(new_position)
    end

    valid_moves
  end

  def valid_position?(position)
    x, y = position
    x >= 0 && x < @board_size && y >= 0 && y < @board_size
  end

  def display_result(start, finish, path)
    moves_count = path.length - 1
    puts "You made it in #{moves_count} moves! Here's your path:"

    path.each_with_index do |position, index|
      if index == 0
        puts "Start: #{position}"
      elsif index == path.length - 1
        puts "End: #{position}"
      else
        puts "Move #{index}: #{position}"
      end
    end
  end
end

game = KnightsTravails.new
puts "Test 1"
game.knight_moves([0, 0], [1, 2])
puts "Test 2"
game.knight_moves([0, 0], [3, 3])
puts "Test 3"
game.knight_moves([0, 0], [7, 7])