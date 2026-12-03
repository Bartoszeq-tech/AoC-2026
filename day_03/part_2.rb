require 'matrix'
require 'set'

data = Matrix[*
  File.readlines('example.txt', chomp: true)
  .map { |line| line.split("") }
]
trees = data.each_with_index.filter_map { |v, y, x| [x, y] if v == "#" }.to_set

squares = trees.sum { |x, y|
  trees.count { |a, b|
    dx, dy = x - a, b - y
    dx >= 0 && dy > 0 && trees.include?([x + dy, y + dx]) && trees.include?([a + dy, b + dx])
  }
}

puts "Squares :: " + squares.to_s