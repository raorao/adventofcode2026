
enum Waypoint
  Red
  Orange
  Yellow
  Green
  Blue
  Violet
end

def parse_waypoint(raw : String) : Waypoint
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

COLORS = ["red", ""]


def part1(str : String) : Int32
  instructions : Array(Waypoint) = str
    .split("")
    .map { |char| parse_waypoint(char) }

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

EXAMPLE_INPUT = "obbvb"
REAL_INPUT = File.read("./input.txt").strip


puts "part 1"
puts "Example input #{part1(EXAMPLE_INPUT)}"
puts "Real input #{part1(REAL_INPUT)}"

# puts "part 2"
# puts "Example input #{part2(EXAMPLE_INPUT)}"
# puts "Real input #{part2(REAL_INPUT)}"
