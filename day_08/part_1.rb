data = File.readlines("example.txt").map do |line|
  line.split(":").last.strip
end

seed = data[0].to_s
start = data[1].to_i
length = data[2].to_i
step = 1

while seed.length < start + length - 1
  seed << seed[step - 1, step].reverse
  step += 1
end

puts seed[start - 1, length]