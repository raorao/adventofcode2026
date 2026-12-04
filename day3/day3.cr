# every row has N candididates
# given

EXAMPLE_INPUT = <<-TEXT
  #...#
  .....
  .....
  .....
  #...#
  TEXT

  # A Tree(@x=1, @y=0),
  # B Tree(@x=4, @y=1),
  # x difference = 3, y difference = 1

  # C = Tree(@x=3, @y=4),
    # x 3 = B.x - Dy
    # y 4 = B.y + Dy
  # D = Tree(@x=0, @y=3)
    # x = C.x - Dx
    # y = C.y - Dy

record Tree, x : Int32, y : Int32

def part1(map : Array(String)) : Int32
  trees = Set(Tree).new

  map.each_with_index do |row, y|
    row.split("").each_with_index do |point, x|
      if point == "#"
        trees.add(Tree.new(x,y))
      end
    end
  end

  successes = 0

  trees.each do |tree|
    top_rights = trees.select { |c| c.y == tree.y && c.x > tree.x }
    top_rights.each do |right|
      target_y = tree.y + (right.x - tree.x)
      has_bottom_left = trees.includes?(Tree.new(tree.x, target_y))
      has_bottom_right = trees.includes?(Tree.new(right.x, target_y))
      if has_bottom_left && has_bottom_right
        successes += 1
      end
    end
  end
  successes
end

def part2(map : Array(String)) : Int32
  trees = Set(Tree).new

  map.each_with_index do |row, y|
    row.split("").each_with_index do |point, x|
      if point == "#"
        trees.add(Tree.new(x,y))
      end
    end
  end

  successes = 0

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
        successes += 1
      end

    end
  end
  successes
end

REAL_INPUT = File.read("./input.txt").split(/\n/)[0...-1]


puts "part 1"
puts "Example input #{part1(EXAMPLE_INPUT.split(/\n/))}"
puts "Real input #{part1(REAL_INPUT)}"

puts "part 2"
puts "Example input #{part2(EXAMPLE_INPUT.split(/\n/))}"
puts "Real input #{part2(REAL_INPUT)}"
