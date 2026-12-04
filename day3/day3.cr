# every row has N candididates
# given



record Tree, x : Int32, y : Int32

def parse(map : Array(String)) : Set(Tree)
  trees = Set(Tree).new

  map.each_with_index do |row, y|
    row.split("").each_with_index do |point, x|
      if point == "#"
        trees.add(Tree.new(x,y))
      end
    end
  end

  trees
end

def part1(map : Array(String)) : Int32
  trees = parse(map)

  squares = 0

  trees.each do |tree|
    top_rights = trees.select { |c| c.y == tree.y && c.x > tree.x }
    top_rights.each do |right|
      target_y = tree.y + (right.x - tree.x)
      has_bottom_left = trees.includes?(Tree.new(tree.x, target_y))
      has_bottom_right = trees.includes?(Tree.new(right.x, target_y))
      if has_bottom_left && has_bottom_right
        squares += 1
      end
    end
  end

  squares
end

def part2(map : Array(String)) : Int32
  trees = parse(map)

  squares = 0

  trees.each do |tree|
    corner_two_candidates = trees.select do |candidate|
      candidate.y >= tree.y && candidate.x > tree.x && tree != candidate
    end


    corner_two_candidates.each do |corner_two|
      deltaX = corner_two.x - tree.x
      deltaY = corner_two.y - tree.y
      corner_three = Tree.new(corner_two.x - deltaY, corner_two.y + deltaX)
      corner_four = Tree.new(corner_three.x - deltaX, corner_three.y - deltaY)

      if trees.includes?(corner_three) && trees.includes?(corner_four)
        squares += 1
      end

    end
  end

  squares
end

REAL_INPUT = File.read("./input.txt").split(/\n/)[0...-1]

EXAMPLE_INPUT = <<-TEXT
  #...#
  .....
  .....
  .....
  #...#
  TEXT

puts "part 1"
puts "Example input #{part1(EXAMPLE_INPUT.split(/\n/))}"
puts "Real input #{part1(REAL_INPUT)}"

puts "part 2"
puts "Example input #{part2(EXAMPLE_INPUT.split(/\n/))}"
puts "Real input #{part2(REAL_INPUT)}"
