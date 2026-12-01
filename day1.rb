lines = File.open('inputs/day1.txt').readlines

numbers = lines.filter { |l| !l.chomp.empty? }.map { |l| l.to_i }

tallied_numbers = numbers.tally.sort_by { |_,v| v }.map { |k,_| k }

puts "part 1 #{tallied_numbers.reverse.first(3).inject(:*)}"
puts "part 2 #{tallied_numbers.first(3).inject(:*)}"

