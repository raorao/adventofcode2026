record Append, value : String
record Multiply, value : Int32
record Divide, value : Int32
record Replace, old : String, new : String
record Octalize
record Backspace

alias Operation = Append | Multiply | Divide | Replace | Octalize | Backspace

def parse(str : String) : Array(Operation)
  str.split(" ").map do |raw|
    case raw
    when /\[(\d+)\]/          then Append.new($1)
    when /\[\*(\d+)\]/        then Multiply.new($1.to_i)
    when /\[\/(\d+)\]/        then Divide.new($1.to_i)
    when /\[(\d+)->(\d+)\]/   then Replace.new($1, $2)
    when "[oct]"              then Octalize.new
    when "[bksp]"             then Backspace.new
    else     raise "unknown operation"
    end
  end
end

def part1and2(str : String, max_presses : Int32) : Int32
  operations = parse(str)
  candidates = Set.new([0])

  (1..max_presses).each do
    orig_size = candidates.size
    operations.cartesian_product(candidates.to_a).each do |(operation, num)|
      new_num = case operation
        when Append     then (num.to_s + operation.value.to_s).to_i
        when Multiply   then num * operation.value
        when Divide     then num // operation.value
        when Replace    then num.to_s.gsub(/#{operation.old}/, operation.new).to_i
        when Octalize   then num.to_s(8).to_i
        when Backspace  then num > 9 ? num.to_s[0..-2].to_i : 0
        else 0
      end

      if new_num.to_s.size <= 4
        candidates << new_num
      end
    end

    if orig_size == candidates.size
      break
    end
  end

  candidates.sum
end

def part1(str : String) : Int32
  part1and2(str, 3)
end

def part2(str : String) : Int32
  part1and2(str, Int32::MAX)
end

EXAMPLE_INPUT = "[9] [*9] [/2] [1->9] [oct] [bksp]"
REAL_INPUT = "[0->9] [5] [1->9] [oct] [*7] [bksp] [7] [*9] [/3]"

puts "part 1"
puts "Example input #{part1(EXAMPLE_INPUT)}"
puts "Real input #{part1(REAL_INPUT)}"

puts "part 2"
puts "Example input #{part2(EXAMPLE_INPUT)}"
puts "Real input #{part2(REAL_INPUT)}"
