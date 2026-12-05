def main
  STDIN.readlines(chomp: true).chunk {|elem| elem != "" or nil}.each do |_, e|
    step_1 = e.map { |line| (calculate_options line, 3).keys.reduce(:+) }
    step_2 = e.map { |line| (calculate_options line).keys.reduce(:+) }

    puts "Step 1: #{step_1}"
    puts "Step 2: #{step_2}"
  end
end

def calculate_options line, depth_limit = nil
  buttons = line.split(" ").map { |e| e[1...-1] }.map { |btn| get_functor btn }

  pending_numbers = [[0,0]]

  pending_numbers.reduce(Hash.new Float::INFINITY) do |all_reachable, next_candidate|
    number, depth = next_candidate
    next_depth = depth + 1
    buttons.map { |e| e.(number) }.uniq.each do |number|
      next if number > 9999
      next if not depth_limit.nil? and next_depth > depth_limit
      if next_depth < all_reachable[number] 
        pending_numbers.push [number, next_depth]
        all_reachable[number] = next_depth
      end
    end
    all_reachable
  end
end

def get_functor button
  case button
    when /\*(\d+)/
      btn_value = $1
      ->(val) { val * btn_value.to_i }
    when /\/(\d+)/
      btn_value = $1
      ->(val) { val / btn_value.to_i }
    when /(\d+)->(\d+)/
      btn_values = [$1, $2]
      ->(val) { 
        val.to_s.gsub(*btn_values).to_i }
    when "oct"
      ->(val) { val.to_s(8).to_i }
    when "bksp"
      ->(val) { (val / 10).floor }
    else
      ->(val) { val * 10 + button.to_i }
  end
end

main