PATTERN = "roygbv"

def main
  program = File.read(ARGV[0])

  puts "program distance: #{count_distance program}"

  reverseish_pattern = PATTERN[0] + PATTERN[1..-1].reverse
  sorted_program = (reverseish_pattern).chars.map do |char|
    char * program.count(char)
  end.join

  puts "sorted distance: #{count_distance sorted_program}"

end

def count_distance program
  program.chars.reduce(0) do |acc, val|
    current_idx = acc % PATTERN.length
    nxt_idx = PATTERN.index(val)
    current_idx -= PATTERN.length if current_idx >= nxt_idx
    dist = current_idx == nxt_idx ? PATTERN.length : nxt_idx - current_idx
    current_idx = nxt_idx
    acc + dist
  end
end

main