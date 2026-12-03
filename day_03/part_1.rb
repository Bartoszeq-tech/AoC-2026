require 'matrix'

data = Matrix[*
  File.readlines('example.txt', chomp: true)
  .map { |line| line.split("") }
]

squares = 0
data.each_with_index do |i, y, x|
  if (i != "#") then next end
  r = data.minor(y, 1, x+1, data.row_size - x).to_a.flatten
  c = data.minor(y+1, data.column_size - y, x, 1).to_a.flatten
  r.each.with_index do |rItem, rIndex|
    if (rItem == "#" && c && c[rIndex] == "#") then
      point = data.to_a[y + rIndex + 1][x + rIndex + 1]
      if (point == "#") then squares = squares + 1 end
    end
  end
end

puts "Squares :: " + squares.to_s