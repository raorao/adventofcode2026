# part 1

EXAMPLE_INPUT = [
  57,
  57,
  55,
  57,
  76,
  78,
  57,
  45,
  43,
  78,
  43,
  76,
  43,
  78,
  57,
  45,
  57,
  76,
  43,
  43,
  76
]

REAL_INPUT = File.read("./input.txt").split(/\n/)[0...-1].map { |n| n.to_i }


def part1(input : Array(Int32))
  input
    .tally
    .to_a
    .sort { |a,b| b[1] <=> a[1] }
    .map { |a| a[0] }
    .first(3)
    .reduce(1) { |a,b| a * b  }
end

def part2(input : Array(Int32))
  input
    .tally
    .to_a
    .sort { |a,b| b[1] <=> a[1] }
    .map { |a| a[0] }
    .last(3)
    .reduce(1) { |a,b| a * b  }
end

puts "part 1"
puts "Example input #{part1(EXAMPLE_INPUT)}"
puts "Real input #{part1(REAL_INPUT)}"

puts "part 2"
puts "Example input #{part2(EXAMPLE_INPUT)}"
puts "Real input #{part2(REAL_INPUT)}"
