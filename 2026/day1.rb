lines = File.readlines(ARGV.first)

freq_dist = Hash.new(0)
lines.map(&:to_i).each do |id|
  freq_dist[id] += 1
end

sorted = freq_dist.to_a.sort_by { it[1] }.map { it[0] }
most_common = sorted.last(3).inject(:*)
least_common = sorted.first(3).inject(:*)

puts "Part 1: #{most_common}"
puts "Part 2: #{least_common}"
