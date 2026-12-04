data = File.readlines('input.txt', chomp: true)

def repeat_length(code)
  (1..code.length).each do |s|
    pattern = Array.new(s)
    validPattern = true

    code.chars.each.with_index do |color, index|
      if (color == "?") then next end
      p = index % s

      if (pattern[p] != nil && pattern[p] != color) then
        validPattern = false
        break
      end

      pattern[p] = color
    end
    if (validPattern) then
      return s
    end
  end
end

part1 = 0
data.each do |x|
  part1 = part1 + repeat_length(x)
end

puts " - Part 1 :: " + part1.to_s