def main
  STDIN.readlines(chomp: true).chunk {|elem| elem != "" or nil}.each do |_, e|
    each_count = e.map { |line| (calculate_instruction line).size }.reduce(:+)
    full_count = (calculate_instruction e.join).size

    puts "Step 1: #{each_count}\nStep 2: #{full_count}"
  end
end

def calculate_instruction barcode
  constraints = barcode.size.times.reduce(Hash.new { |h, k| h[k] = [] }) do |acc, idx|
    acc[barcode[idx]] << idx unless barcode[idx] == "?"
    acc  
  end
  
  return barcode.size.times.lazy.map do |i|
    length = i + 1
    constraints.reduce("?" * length) do |candidate, constrait|
      break nil if candidate.nil?
      val, idxs = *constrait
      idxs.reduce(candidate) do |acc, idx|
        idx_mod = idx % length
        break nil if acc[idx_mod] != "?" and acc[idx_mod] != val
        acc[idx_mod] = val
        acc
      end
    end
  end.compact.first
end

main