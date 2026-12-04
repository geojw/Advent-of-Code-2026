def main(file_name)
  arr = File.readlines(file_name, chomp: true).each.reduce(Hash.new(0)) do |a, v|
    a[v.to_i] += 1; a
  end.sort_by {|_, value| value}.to_h

  puts "product of most common three: #{arr.keys[-3..].reduce(:*)}"
  puts "product of least common three: #{arr.keys[..2].reduce(:*)}"
end
main ARGV[0]