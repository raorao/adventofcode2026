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
  ([Waypoint::Red] + instructions).each_cons(2).sum do |(prev, curr)|
    if curr > prev
      curr.value - prev.value
    else # around the horn
      Waypoint.values.size - prev.value + curr.value
    end
  end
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
