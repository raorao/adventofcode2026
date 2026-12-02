enum Waypoint
  Orange
  Yellow
  Green
  Blue
  Violet
  Red
end

def parse(str : String) Array(Waypoint)
  str.split("").map do |raw|
    case raw
    when "r" then  Waypoint::Red
    when "o" then  Waypoint::Orange
    when "y" then  Waypoint::Yellow
    when "g" then  Waypoint::Green
    when "b" then  Waypoint::Blue
    when "v" then  Waypoint::Violet
    else     raise "unknown waypoint"
    end
  end
end


def part1(instructions : Array(Waypoint)) : Int32
  position = 0
  color = Waypoint::Red

  instructions.each do |instruction|
    if instruction > color
      position += instruction.value - color.value
    else # instruction <= color
      position += 6 - color.value + instruction.value
    end
    color = instruction
  end

  return position
end

def part2(instructions : Array(Waypoint)) : Int32
  part1(instructions.sort.reverse)
end

REAL_INPUT = parse(File.read("./input.txt").strip)

puts "part 1"
puts "Example input #{part1(parse("obbvb"))}"
puts "Real input #{part1(REAL_INPUT)}"

puts "part 2"
puts "Example input #{part2(parse("rybryb"))}"
puts "Real input #{part2(REAL_INPUT)}"
