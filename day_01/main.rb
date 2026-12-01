items = Hash.new(0)

File.readlines("input.txt", chomp: true).each do |x|
    items[x.to_i] = items[x.to_i] + 1
end
items = Hash[ items.sort_by { |key, val| val } ]
reversed_items = Hash[items.to_a.reverse]

part_1 = reversed_items.keys[0] * reversed_items.keys[1] * reversed_items.keys[2]
part_2 = items.keys[0] * items.keys[1] * items.keys[2]

puts "Part 1 :: " + part_1.to_s
puts "Part 2 :: " + part_2.to_s