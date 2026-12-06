require 'set'

def main
  STDIN.readlines(chomp: true).chunk {|elem| elem != "" or nil}.each do |_, e|
    step_1 = find_center(e.reduce(Hash.new{|h,k| h[k] = [] }) { |acc, line| add_links(acc, line) })
    step_2 = find_coordinate(resolve_grid(e.reduce(Hash.new{|h,k| h[k] = [] }) { |acc, line| add_links(acc, line) }), "2026")
    puts "Step 1: #{step_1}"
    puts "Step 2: #{step_2}"
  end
end

def add_links links, new_line
  source, dests = new_line.split "-"
  dests = dests.split ","
  dests.reduce(links) do |acc, dest|
    acc[source] << dest
    acc[dest] << source
    acc
  end
end

def find_center graph
  while graph.size > 1
    to_remove = graph.each.reduce(Hash.new) do |acc, pair|
      key, value = pair
      if value.size < 4
        acc[key] = value
      end
      acc
    end

    to_remove.each do |key, values|
      graph.delete key
      values.each do |value|
        graph[value].delete(key) if graph.include? value
      end
    end
  end
  graph.keys.first
end

def resolve_grid graph
  first_corner_key, first_corner_values = graph.find do |key, value| value.size == 2 end
  grid = Hash.new{|h,k|h[k] = Hash.new []}
  used = Set.new
  
  x_pos, y_pos = 0, 0
  grid[x_pos][y_pos] = first_corner_key
  used << first_corner_key
  while true do
    x_pos += 1
    previous_node = grid[x_pos - 1][y_pos]
    potential_values = graph[previous_node] - [previous_node]
    potential_values.reject! do |value| graph[value].size > 3 end
    potential_values.reject! do |value| used.include? value end
    grid[x_pos][y_pos] = potential_values.first
    used << potential_values.first
    break if graph[potential_values.first].size == 2
  end
  
  x_pos, y_pos = 0, 0
  while true do
    y_pos += 1
    previous_node = grid[x_pos][y_pos - 1]
    potential_values = graph[previous_node] - [previous_node]
    potential_values.reject! do |value| graph[value].size > 3 end
    potential_values.reject! do |value| used.include? value end
    grid[x_pos][y_pos] = potential_values.first
    used << potential_values.first
    break if graph[potential_values.first].size == 2
  end
  
  x_pos, y_pos = 0, grid.size - 1
  while true do
    x_pos += 1
    previous_node = grid[x_pos - 1][y_pos]
    potential_values = graph[previous_node] - [previous_node]
    potential_values.reject! do |value| graph[value].size > 3 end
    potential_values.reject! do |value| used.include? value end
    grid[x_pos][y_pos] = potential_values.first
    used << potential_values.first
    break if graph[potential_values.first].size == 2
  end
  
  x_pos, y_pos = grid.first.last.keys.max, 0
  while true do
    y_pos += 1
    previous_node = grid[x_pos][y_pos - 1]
    potential_values = graph[previous_node] - [previous_node]
    potential_values.reject! do |value| graph[value].size > 3 end
    potential_values.reject! do |value| used.include? value end
    break if potential_values.size == 0
    grid[x_pos][y_pos] = potential_values.first
    used << potential_values.first
    break if graph[potential_values.first].size == 2
  end


  x_pos = 0
  while true
    x_pos += 1
    y_pos = 0
    break if grid[x_pos][y_pos + 1].size > 0
    while true
      y_pos +=1
      potential_values = graph[grid[x_pos - 1][y_pos]] & graph[grid[x_pos][y_pos - 1]]
      potential_values.reject! do |value| used.include? value end
      break if potential_values.size == 0
      grid[x_pos][y_pos] = potential_values.first
      used << potential_values.first
    end
  end

  grid
end

CONSTRAINTS = {
  "1" => [47,30],
  "2" => [29,59],
  "3" => [56,35]
}

def find_coordinate grid, node
  x_keys = grid.keys.to_a
  y_keys = grid[0].keys.to_a

  options = [
    [x_keys, y_keys],
    [x_keys, y_keys.reverse],
    [x_keys.reverse, y_keys],
    [x_keys.reverse, y_keys.reverse],
    [y_keys, x_keys],
    [y_keys, x_keys.reverse],
    [y_keys.reverse, x_keys],
    [y_keys.reverse, x_keys.reverse],
  ]

  options.each do |opt|
    ids_pos = Hash.new
    x_keys.zip(opt[0]).reduce(ids_pos) do |pos__x, x_pair|
      x_pos_base, x_pos_trans = x_pair
      y_keys.zip(opt[1]).reduce(pos__x) do |pos__y, y_pair|
        y_pos_base, y_pos_trans = y_pair
        pos__y[grid[y_pos_trans][x_pos_trans]] = [x_pos_base, y_pos_base]
        pos__y
      end
    end

    first_constraint_idx, first_constraint_value = CONSTRAINTS.first
    first_delta = [first_constraint_value[0] - ids_pos[first_constraint_idx][0], first_constraint_value[1] - ids_pos[first_constraint_idx][1]]

    return add_array_elems ids_pos[node], first_delta if CONSTRAINTS.all? do |ct| 
      idx, value = ct
      add_array_elems(ids_pos[idx], first_delta) == value 
    end
  end  
end

def add_array_elems a, b
  a.zip(b).map do |e| e.reduce :+ end 
end

main