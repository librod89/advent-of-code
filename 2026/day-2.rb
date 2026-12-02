## Usage: ruby day-2.rb <path to file>

WAYPOINTS = 'roygbv'

def run(file, version = 1)
  File.open(file).each do |line|
    break if line.empty?

    @program = line.strip.split('')
  end

  travel(version)
end

def travel(version)
  @waypoints = WAYPOINTS.split('')
  program_position = 0
  pos = 0
  distance = 0

  while program_position < @program.length do
    waypoint = @program[program_position]

    if version == 2
      program_slice = @program.slice(program_position, @program.length)
      waypoint, _ = pick_the_highest(program_slice, pos)

      wp_i = program_slice.index(waypoint)
      prev = @program[program_position]
      @program[program_position + wp_i] = prev
      @program[program_position] = waypoint
    end

    new_pos = move(pos, waypoint)

    distance += new_pos - pos
    pos = new_pos
    program_position += 1
  end

  puts "Final distance = #{distance}"
end

def move(pos, wp)
  i = pos + 1
  while true do
    if i >= @waypoints.length
      @waypoints = @waypoints + WAYPOINTS.split('')
    end

    return i if @waypoints[i] == wp

    i += 1
  end
end

def pick_the_highest(program, pos)
  score = {}
  program.uniq.each do |p|
    i = pos + 1
    while true do
      if i >= @waypoints.length
        @waypoints = @waypoints + WAYPOINTS.split('')
      end

      if @waypoints[i] == p
        score[p] = i - pos
        break
      end

      i += 1
    end
  end
  score.sort_by{ |k,v| v }.reverse[0]
end

if ARGV[0].nil?
  puts "Missing path to input file"
  exit 0
end

puts "::::::::::::::::: Part 1 :::::::::::::::::"
puts run(ARGV[0])

puts "::::::::::::::::: Part 2 :::::::::::::::::"
puts run(ARGV[0], 2)
