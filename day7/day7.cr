alias Node = String
alias Coordinate = Tuple(Int32, Int32)

record At, x : Int32, y : Int32
record From, x : Int32, y : Int32, target : Node
record Between, target_two : Node, target_one : Node

alias Instruction = At | From | Between

def part1(str : String, target  : Node) : Coordinate
  hash = Hash(String, Instruction).new

  str.split(/\n/).each do |raw|
  #   # parse raw into hash
    parts = raw.strip.split(" ")
    node = parts[0]

    operation = if parts[2] == "at"
      coords = parts[3].split(",")
      At.new(coords[0].to_i, coords[1].to_i)
    elsif parts[2] == "between"
      Between.new(parts[3], parts[5])
    else  # this is from
      coords = parts[2].split(",")
      From.new(coords[0].to_i, coords[1].to_i, parts[4])
    end

    hash[node] = operation
  end

  evaluate(hash[target], hash)
end

def evaluate(instruction : Instruction, graph : Hash(String, Instruction)) : Coordinate
  # p "evaluate #{instruction}"
  case instruction
  when At then
    {instruction.x, instruction.y}
  when From then
    targetCoords = evaluate(graph[instruction.target], graph)
    {instruction.x + targetCoords[0], instruction.y + targetCoords[1]}
  when Between then
    target1Coords = evaluate(graph[instruction.target_one], graph)
    target2Coords = evaluate(graph[instruction.target_two], graph)
    xDistance = (target1Coords[0] - target2Coords[0]).abs
    yDistance = (target1Coords[1] - target2Coords[1]).abs
    {
      Math.min(target1Coords[0], target2Coords[0]) + (xDistance // 2),
      Math.min(target1Coords[1], target2Coords[1]) + (yDistance // 2)
    }
  else raise "we messed up"
  end
end

example = <<-TEXT
  A is at 10606,13707
  B is +17,-161 from A
  C is -91,+60 from D
  E is at 10379,13888
  G is +0,-0 from H
  SHOVEL is between F and C
  F is at 9960,13817
  D is between E and B
TEXT

real_input = File.read("./input.txt")[0...-1]

p "Example input #{part1(example, "SHOVEL")}"
p "Real input #{part1(real_input, "SHOVEL")}"
# p "Real input #{part1(real_input, "X")}"
