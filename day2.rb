$pattern = ['r','o','y','g','b','v']

lines = File.open('inputs/day2.txt').readlines

program = lines[0].chomp
program = "r#{program}" # always start at r

def distance_between(current_position, instruction)
  distance = $pattern.index(instruction) - $pattern.index(current_position)

  if distance == 0
    distance = 6
  elsif distance < 0
    distance = 6 + distance
  end
  distance
end

def calc_distance(program)
  program.chars
         .first(program.length - 1)
         .map
         .with_index { |cur_pos, i|  distance_between(cur_pos, program[i+1]) }
         .sum
end

puts "pt1: #{calc_distance(program)}"

pt2_sorted_program = program.chars.sort_by { |a| $pattern.index(a) }.reverse.join('')
puts "pt2: #{calc_distance(pt2_sorted_program)}"
