
alias Lights = Hash(Int32, Set(Int32))

def parse(strs : Array(String)) : Lights
  arr = strs.map do |raw|
    id, str = raw.split('-')
    neighbors = str.split(",").map(&.to_i).to_set
    {id.to_i, neighbors}
  end

  hash = arr.to_h

  # fill in bidirectional connections
  arr.map do |(id, neighbors)|
    neighbors.each do |neighbor|
      hash[neighbor] ||= Set(Int32).new
      hash[neighbor].add(id)
    end
  end

  hash
end

def part1(strs : Array(String)) : Int32
  lights = parse(strs)

  to_visit = lights.select { |_,neighbors| neighbors.size == 2 }.keys.to_set
  visited = Set(Int32).new

  while (lights.keys.size - visited.size) > 1
    to_visit.each do |id|
      if(!visited.includes?(id))
        visited.add(id)
        to_visit.concat(lights[id])
      end
    end
  end

  remaining = lights.keys.to_set - visited
  remaining.first
end

alias Position = {Int32,Int32}

def part2(strs : Array(String)) : Position
  lights = parse(strs)
  one = draw_circle({47,30}, distance_between(lights, 1, 2026))
  two = draw_circle({29,59}, distance_between(lights, 2, 2026))
  three = draw_circle({56,35}, distance_between(lights, 3, 2026))
  p (one & two & three).to_a.sort.each { |(x, y)| p({x, y, x + y, x - y}) }
  (one & two & three).first
end

def draw_circle(start : Position, distance : Int32) : Set(Position)
  p "distance #{distance} from #{start}"
  start_x, start_y = start

  possible_xs = ((start_x - distance)..(start_x + distance)).to_a
  possible_ys = ((start_y - distance)..(start_y + distance)).to_a

  valid_points = Set(Position).new

  possible_xs.cartesian_product(possible_ys).each do |(x, y)|
    # p [x, start_x, y, start_y, distance]
    if ((x - start_x).abs + (y - start_y).abs) == distance
      valid_points.add({x,y})
    end
  end

  valid_points
end

def distance_between(lights : Lights, start_id : Int32, end_id : Int32) Int32
  candidates = lights[start_id].map { |id| {1,id} }
  visited = Set(Int32).new

  while true
    distance, id = candidates.shift

    return distance if id == end_id

    lights[id].map do |neighbor|
      if(!visited.includes?(neighbor))
        visited.add(neighbor)
        candidates << { distance + 1, neighbor}
      end
    end
  end
end

EXAMPLE_INPUT = <<-TEXT
  7-8
  6-9,8
  1-4,6
  5-7,6,2
  9-2,4
  3-1
  8-3
  TEXT

REAL_INPUT = File.read("./input.txt").split(/\n/)[0...-1]

puts "part 1"
puts "Example input #{part1(EXAMPLE_INPUT.split(/\n/))}"
puts "Real input #{part1(REAL_INPUT)}"


# puts "part 2"
puts "Real input #{part2(REAL_INPUT)}"
