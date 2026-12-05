def main
  STDIN.readlines(chomp: true).chunk {|elem| elem != "" or nil}.each do |_, e|
    step_1 = e.map { |line| (calculate_options line, 3).keys.reduce(:+) }
    step_2 = e.map { |line| (calculate_options line).keys.reduce(:+) }

    puts "Step 1: #{step_1}"
    puts "Step 2: #{step_2}"
  end
end

def calculate_options line, depth_limit = Float::INFINITY
  buttons = line.split(" ").map { |e| e[1...-1] }

  pending_numbers = [[0,0]]

  pending_numbers.reduce(Hash.new Float::INFINITY) do |all_reachable, next_candidate|
    number, depth = next_candidate
    next all_reachable if depth >= depth_limit
    next_depth = depth + 1
    buttons.map { |btn| press_button number, btn }.uniq.reject { |val| val > 9999 }.reduce(all_reachable) do |reachable, number|
      if next_depth < reachable[number] 
        pending_numbers.push [number, next_depth]
        reachable[number] = next_depth
      end
      reachable
    end
  end
end

def press_button value, button
  case button
    when /\*(\d+)/
      value * $1.to_i
    when /\/(\d+)/
      value / $1.to_i
    when /(\d+)->(\d+)/
      value.to_s.gsub($1, $2).to_i
    when "oct"
      value.to_s(8).to_i
    when "bksp"
      (value / 10).floor
    else
      value * 10 + button.to_i
  end
end

main