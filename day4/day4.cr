
@[Flags]
enum Color
  Red
  Orange
  Yellow
  Green
  Blue
  Violet

  def ==(other : Color) : Bool
    value == other.value || value == All.value || other.value == All.value
  end

  def wild? : Bool
    value == All.value
  end
end

alias Barcode = Array(Color)

def parse(strs : Array(String)) : Array(Barcode)
  strs.map do |str|
    str.split("").map do |raw|
      case raw
      when "r" then  Color::Red
      when "o" then  Color::Orange
      when "y" then  Color::Yellow
      when "g" then  Color::Green
      when "b" then  Color::Blue
      when "v" then  Color::Violet
      when "?" then  Color::All
      else     raise "unknown color"
      end
    end
  end
end

def shortest_pattern(pattern : Barcode, barcode : Barcode) : Int32
  return pattern.size if pattern.cycle.first(barcode.size).to_a == barcode
  return Int32::MAX  if pattern.size == barcode.size

  next_char = barcode[pattern.size]

  if next_char.wild?
    Color.values.min_of do |color|
      shortest_pattern(pattern + [color], barcode)
    end
  else
    shortest_pattern(pattern + [next_char], barcode)
  end
end

def part1(str : Array(String)) Int32
  barcodes = parse(str)

  barcodes.sum do |barcode|
    shortest_pattern([] of Color, barcode)
  end
end


EXAMPLE_INPUT = <<-TEXT
  rgbrgbrgbr
  ?rv
  o??v???y
  ??bg?v??
  ??b?????
  ???
  TEXT

REAL_INPUT = File.read("./input.txt").split(/\n/)[0...-1]

puts "part 1"
puts "Example input #{part1(EXAMPLE_INPUT.split(/\n/))}"
puts "Real input #{part1(REAL_INPUT)}"

# puts "part 2"
# puts "Example input #{part2(EXAMPLE_INPUT.split(/\n/))}"
# puts "Real input #{part2(REAL_INPUT)}"
