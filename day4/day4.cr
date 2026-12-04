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

def part1(str : Array(String)) Int32
  barcodes = parse(str)
  barcodes.sum { |barcode| shortest_pattern(barcode) || Int32::MAX }
end

def shortest_pattern(barcode : Barcode) : Int32 | Nil
  (1..barcode.size).find do |pattern_length|
    pattern = Array(Color).new(pattern_length, Color::None)

    # set pattern colors based on what's observed in the barcode.
    # overwriting is fine, since the resulting pattern will not be valid
    barcode.each_with_index do |color, index|
      if !color.wild?
        pattern[index % pattern_length] = color
      end
    end

    barcode == pattern.cycle.first(barcode.size).to_a
  end
end

def part2(str : Array(String)) Int32
  part1([str.join])
end


EXAMPLE_INPUT = <<-TEXT
  rro??
  ?g
  ?g???
  ??r?????
  ??g?
  ??
  yy?v?o
  ???v
  b?g??
  ?y??v?or
  ????r?o
  ??
  ?????
  ?r??v?r
  TEXT

REAL_INPUT = File.read("./input.txt").split(/\n/)[0...-1]

puts "part 1"
puts "Example input #{part1(EXAMPLE_INPUT.split(/\n/))}"
puts "Real input #{part1(REAL_INPUT)}"

puts "part 2"
puts "Example input #{part2(EXAMPLE_INPUT.split(/\n/))}"
puts "Real input #{part2(REAL_INPUT)}"
