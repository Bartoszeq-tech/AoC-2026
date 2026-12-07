data = File.readlines('input.txt', chomp: true)
rows = []

data.each do |line|
  row = Hash.new(0)

  case line
  when /^(\w+) is at (-?\d+),(-?\d+)$/
    row[$1] += 1
    row[:x], row[:y] = $2.to_i, $3.to_i
  when /^(\w+) is ([+-]?\d+),([+-]?\d+) from (\w+)$/
    row[$1] += 1
    row[$4] -= 1
    row[:x], row[:y] = $2.to_i, $3.to_i
  when /^(\w+) is between (\w+) and (\w+)$/
    row[$1] += 2
    row[$2] -= 1
    row[$3] -= 1
  else
    next
  end

  rows.push(row)
end

pivots = {}
rows.each do |row|
  loop do
    row.delete_if { |key, value| value == 0 }

    name = (row.keys - [:x, :y]).min
    if (name == nil) then break end

    factor = row[name]

    if (pivots[name] == nil) then
      row.transform_values! { |v| v.to_r / factor }
      pivots[name] = row
      break
    end

    pivots[name].each do |key, value|
      row[key] -= factor * value
    end
  end
end

pivots.keys.sort.reverse_each do |name|
  row = pivots[name]

  pivots.each do |other, equation|
    if (other == name || equation[name] == 0) then next end

    factor = equation[name]

    row.each do |key, value|
      equation[key] -= factor * value
    end

    equation.delete_if { |key, value| value == 0 }
  end
end

part1 = [pivots["SHOVEL"][:x], pivots["SHOVEL"][:y]]
part2 = [pivots["X"][:x], pivots["X"][:y]]

puts "Part 1 :: " + part1.map(&:to_i).join(",")
puts "Part 2 :: " + part2.map(&:to_i).join(",")