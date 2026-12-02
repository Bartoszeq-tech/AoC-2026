$pattern = "roygbv"

def stepsToNextColor(c, n)
    travelTime = 0
    nextItem = $pattern.index(c) + 1

    while true do
        if (nextItem > $pattern.length-1) then
            nextItem = 0
        end
        if ($pattern[nextItem] == n) then
            return travelTime + 1
        else
            travelTime = travelTime + 1
            nextItem = nextItem + 1
        end
    end
end

data = File.read("example.txt", chomp: true).split("")
totalDistance = 0

totalDistance = totalDistance + stepsToNextColor($pattern[0], data[0])
data.each.with_index do |x, i|
    if (i >= data.length - 1) then
        break
    end
    dist = stepsToNextColor(x, data[i+1])
    puts "From [" + x.to_s + "] to [" + data[i+1].to_s + "] - Distance: " + dist.to_s
    totalDistance = totalDistance + dist
end

puts "Part 1 :: " + totalDistance.to_s