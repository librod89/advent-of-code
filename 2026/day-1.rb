## Usage: ruby day-1.rb <path to file>

def run(file, reverse)
  hash = {}
  File.open(file).each do |line|
    break if line.empty?

    num = line.strip.to_i

    if hash.key?(num)
      hash[num] += 1
    else
      hash[num] = 1
    end
  end

  keys = hash.sort_by { |k, v| v }.to_h.keys
  keys = keys.reverse if reverse
  puts keys.slice(0, 3).reduce(:*)
end

def print_hash(hash)
  hash.each do |k, v|
    puts "#{k} - #{v}"
  end
end

if ARGV[0].nil?
  puts "Missing path to input file"
  exit 0
end

puts "::::::::::::::::: Part 1 :::::::::::::::::"
puts run(ARGV[0], true)

puts "::::::::::::::::: Part 2 :::::::::::::::::"
puts run(ARGV[0], false)
