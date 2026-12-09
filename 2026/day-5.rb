## Usage: ruby day-5.rb <path to file>

def run(file)
  @numbers = {}
  buttons = []
  File.open(file).each do |line|
    break if line.empty?

    buttons = line.strip.split(' ')
  end

  combinations(buttons)

  @numbers.values.map(&:to_i).uniq.sum
end

def combinations(buttons)
  buttons.each do |button_a|
    @numbers["#{button_a}"] = press_buttons(button_a, nil, nil)

    buttons.each do |button_b|
      @numbers["#{button_a}#{button_b}"] = press_buttons(button_a, button_b, nil) unless @numbers.key?("#{button_a}#{button_b}")

      buttons.each do |button_c|
        @numbers["#{button_a}#{button_b}#{button_c}"] = press_buttons(button_a, button_b, button_c) unless @numbers.key?("#{button_a}#{button_b}#{button_c}")
      end
    end
  end
end

def press_buttons(*buttons)
  current = '0'

  buttons.each do |button|
    next if button.nil?

    prev_current = current

    if button.match?(/\[\d\]/) # [A]
      num = button.split('')[1]
      current = (current == '0' ? num : current.concat(num))
    elsif button.match?(/\[\*\d\]/) # [*A]
      num = button.split('')[2]
      current = (current.to_i * num.to_i).to_s
    elsif button.match?(/\[\/\d\]/) # [/A]
      num = button.split('')[2]
      current = (current.to_i / num.to_i).to_s
    elsif button.match?(/\[\d->\d\]/) # [A->B]
      num1 = button.split('')[1]
      num2 = button.split('')[4]
      current = current.gsub(num1, num2)
    elsif button.match?(/[\[][o][c][t]\]/) # [oct]
      current = current.to_i.to_s(8)
    elsif button.match?(/[\[][b][k][s][p]\]/) # [bksp]
      current = (current == '0' ? current : current.chop)
    end

    if current.length > 4
      current = prev_current
      break
    end
  end

  current
end

if ARGV[0].nil?
  puts "Missing path to input file"
  exit 0
end

puts "::::::::::::::::: Part 1 :::::::::::::::::"
puts run(ARGV[0])
