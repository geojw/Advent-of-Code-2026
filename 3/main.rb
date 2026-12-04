require 'benchmark'

TREE = '#'
GRASS = '.'

def main
  STDIN.readlines(chomp: true).chunk {|elem| elem != "" or nil}.each do |_, e|
    grid_squares = 0
    rotated_squares = 0;
    grid_runtime = Benchmark.realtime do grid_squares = find_squares e end
    rotated_runtime = Benchmark.realtime do rotated_squares = find_squares_rotated e end

    puts "grid-aligned: #{grid_squares} (#{"%0.2f" % (grid_runtime * 1000)}ms), rotated: #{rotated_squares} (#{"%0.2f" % (rotated_runtime * 1000)}ms)"
  end
end

def find_squares data
  size_x, size_y = data[0].size, data.size
  sq_count = 0

  (0...size_x).each do |x_pos|
    (0...size_y).each do |y_pos|
      value = data[y_pos][x_pos]
      if value == TREE
        rest_x, rest_y = size_x - x_pos, size_y - y_pos
        (1...[rest_x, rest_y].min).each do |sq_size|
          if [data[y_pos][x_pos + sq_size],
              data[y_pos + sq_size][x_pos],
              data[y_pos + sq_size][x_pos + sq_size]].all? TREE
              sq_count += 1
          end
        end
      end
    end
  end
  sq_count
end

def find_squares_rotated data
  size_x, size_y = data[0].size, data.size
  sq_count = 0

  (0...size_x).each do |x_pos|
    (0...size_y).each do |y_pos|
      if data[y_pos][x_pos] == TREE
        rest_x, rest_y = size_x - x_pos, size_y - y_pos
        (1...rest_x).each do |x_delta|
          (0...[rest_y - x_delta, x_pos + 1].min).each do |y_delta|
            if data[y_pos + y_delta][x_pos + x_delta] == TREE and
                data[y_pos + y_delta + x_delta][x_pos + x_delta - y_delta] == TREE and
                data[y_pos + x_delta][x_pos - y_delta] ==  TREE
                sq_count += 1
            end
          end
        end
      end
    end
  end
  sq_count
end

main