data = Hash.new { |hash, key| hash[key] = [] }

File.readlines("input.txt", chomp: true).each do |l|
  id, conn = l.split("-")
  conn.split(",").map(&:to_i).each do |x|
    data[x].push(id.to_i)
    data[id.to_i].push(x)
  end
end

def bfs(graph, start)
  queue = [start]
  distances = { start => 0 }
  until queue.empty?
    curr = queue.shift
    graph[curr].each do |n|
      next if distances.key?(n)
      distances[n] = distances[curr] + 1
      queue.push(n)
    end
  end
  return distances
end

def cords(id, dist_a, dist_b, side)
  x = (dist_a[id] - dist_b[id] + side) / 2
  y = dist_a[id] - x

  [x, y]
end

corners = data.select { |id, n| n.size == 2 }.keys
distances = corners.to_h do |c|
  [c, bfs(data, c)]
end

a = corners.first
dist_a = distances[a]
b = (corners - [a]).min_by { |c| dist_a[c] }
dist_b = distances[b]

side = dist_a[b]

positions = [1, 2, 3, 2026].to_h do |id|
  [id, cords(id, dist_a, dist_b, side)]
end

transformations = [
  ->(x, y) { [ x,  y] },
  ->(x, y) { [-y,  x] },
  ->(x, y) { [-x, -y] },
  ->(x, y) { [ y, -x] },
  ->(x, y) { [-x,  y] },
  ->(x, y) { [ x, -y] },
  ->(x, y) { [ y,  x] },
  ->(x, y) { [-y, -x] }
]

expected = {
  1 => [47, 30],
  2 => [29, 59],
  3 => [56, 35]
}

result = nil
transformations.each do |t|
  transformed = positions.transform_values do |x, y|
    t.call(x, y)
  end
  dx = expected[1][0] - transformed[1][0]
  dy = expected[1][1] - transformed[1][1]

  translated = transformed.transform_values do |x, y|
    [x + dx, y + dy]
  end

  next unless expected.all? { |id, pos| translated[id] == pos }

  result = translated[2026]
  break
end

puts "Part 2 :: " + result.join(",")