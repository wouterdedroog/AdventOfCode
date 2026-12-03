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

puts "pt1: #{program.chars
         .first(program.length - 1)
         .map
         .with_index { |cur_pos, i|  distance_between(cur_pos, program[i+1]) }
         .sum}"

pt2_sorted_program = program.chars.sort_by { |a| distance_between('r', a) }.reverse.join('')

puts "pt2: #{pt2_sorted_program.chars
         .first(pt2_sorted_program.length - 1)
         .map
         .with_index { |cur_pos, i|  distance_between(cur_pos, pt2_sorted_program[i+1]) }
         .sum}"
