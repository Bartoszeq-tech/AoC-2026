data = File.read("input.txt", chomp: true).split(" ").map { |x| x.tr('[]', '') }

def parseInstruction(inst, screen)
  if (inst == "oct")
    screen = screen.to_i().to_s(8)
  elsif (inst == "bksp")
    if (screen.length > 1)
      screen = screen[0..-2]
    else
      screen = 0
    end
  elsif (inst.include?("*"))
    screen = screen.to_i * inst.tr('*', '').to_i
  elsif (inst.include?("/"))
    screen = screen.to_i / inst.tr('/', '').to_i
  elsif (inst.include?("->"))
    nums = inst.split("->")
    screen = screen.gsub(nums[0].to_s, nums[1].to_s)
  else
    if (screen == "0") 
      screen = inst
    else
      screen = screen + inst.to_s
    end
  end
  return screen.to_s
end

possibilities = Array.new()
possibilities.push(0)

(1..3).each do |i|
  data.repeated_permutation(i).each do |p|
    screen = "0"
    p.each do |inst|
      screen = parseInstruction(inst, screen)
    end
    possibilities.push(screen.to_i)
  end
end

puts possibilities.uniq.sum