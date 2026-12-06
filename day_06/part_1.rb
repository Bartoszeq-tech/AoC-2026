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

corners = data.select { |id, n| n.size == 2 }.keys
distances = corners.map { |c| bfs(data, c) }

middle = data.keys.find do |id|
  distances.map { |d| d[id] }.uniq.size == 1
end

puts "Part 1 :: " + middle.to_s