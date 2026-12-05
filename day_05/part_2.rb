data = File.read("input.txt", chomp: true).split(" ").map { |x| x.tr('[]', '') }

def parseInstruction(inst, oldScreen)
  screen = oldScreen.to_s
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
  if (screen.size > 4) then return oldScreen end
  return screen.to_s
end

seen = { "0" => true }
pending = ["0"]

until pending.empty?
  screen = pending.pop
  data.each do |inst|
    next_screen = parseInstruction(inst, screen)
    next if next_screen.length > 4
    next if seen.key?(next_screen)
    seen[next_screen] = true
    pending.push(next_screen)
  end
end

puts seen.keys.map(&:to_i).uniq.sum