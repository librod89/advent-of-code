## Usage: ruby day-3.rb <path to file>

TREE = '#'
GROUND = '.'

def run(file)
  @map = []
  File.open(file).each do |line|
    break if line.empty?

    @map.push(line.strip.split(''))
  end

  count_squares
end

def count_squares
  count = 0
  @map.each_with_index do |row, i|
    row.each_with_index do |col, j|
      next unless col == TREE

      # puts "Found a tree at #{i},#{j}"
      count += find_squares(i, j)
    end
  end

  count
end

def find_squares(row, col)
  squares = 0
  length = 0
  i, j = row + 1, col
  while i < @map.length do
    length += 1
    if @map[i][j] == TREE
      squares += 1 if square?(i, j, length)
    end

    i += 1
  end

  squares
end

def square?(row, col, length)
  return @map[row][col] == TREE && @map[row - length][col] == TREE &&
    @map[row][col + length] == TREE && @map[row - length][col + length] == TREE
end

if ARGV[0].nil?
  puts "Missing path to input file"
  exit 0
end

puts "::::::::::::::::: Part 1 :::::::::::::::::"
puts run(ARGV[0])
