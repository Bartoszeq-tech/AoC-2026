data = File.readlines("example.txt").map do |line|
  line.split(":").last.strip
end

seed = data[0].to_s
start = data[1].to_i + 100_000_000_000_000
length = data[2].to_i

def char_at(seed, pos)
  while pos > seed.length
    x = pos - seed.length
    step = (Integer.sqrt(8 * x - 7) + 1) / 2
    previous_length = seed.length + step * (step - 1) / 2
    offset = pos - previous_length - 1
    pos = 2 * step - 1 - offset
  end
  seed[pos - 1]
end

puts length.times.map { |i| char_at(seed, start + i) }.join