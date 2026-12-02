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

def bestNextInstruction(current, instructionSet)
    instructionSet = instructionSet.uniq
    bestDistance = 0
    bestInstruction = nil
    instructionSet.each do |inst|
        dist = stepsToNextColor(current, inst)
        if (dist > bestDistance) then
            bestDistance = dist
            bestInstruction = inst
        end
    end
    return bestInstruction
end

data = File.read("example.txt", chomp: true).split("")
totalDistance = 0
prevInstruction = $pattern[0]

data.length.times do
    nextBest = bestNextInstruction(prevInstruction, data)
    distance = stepsToNextColor(prevInstruction, nextBest)
    totalDistance = totalDistance + distance
    data.delete_at(data.index(nextBest))
    prevInstruction = nextBest
end

puts totalDistance