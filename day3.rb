lines = File.open('inputs/day3.txt').readlines

def is_cube?(grid, base_line, base_col, cube_size)
  begin
    return (grid[base_line + cube_size][base_col] == '#' and
      grid[base_line][base_col + cube_size] == '#' and
      grid[base_line + cube_size][base_col + cube_size] == '#')
  rescue
      return false
  end
end

def squares_from_point(grid, linenumber, colnumber)
  indexes_of_tree_in_line = grid[linenumber].each_with_index
                                            .map { |a, i| 
                                              (a == '#' and i >= colnumber) ? i : nil }
                                            .compact

  return 0 if indexes_of_tree_in_line.length < 2

  cube_sizes = indexes_of_tree_in_line.each
                                      .map{ |point| point - colnumber }
                                      .reject { |size| size == 0}

  return cube_sizes.filter { |cube_size| is_cube?(grid, linenumber, colnumber, cube_size) }.size
end

grid = lines.map { |l| l.chomp.split('') }

num_squares = 0
grid.each.with_index do |line, linenumber|
  line.each.with_index do |col, colnumber|
    if col == '#'
      num_squares += squares_from_point(grid, linenumber, colnumber)
    end
  end
end

puts "pt1: #{num_squares}"