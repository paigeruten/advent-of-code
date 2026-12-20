def parse_button(str)
  case str
  when /^\[(\d)\]$/
    [:push, $1.to_i]
  when /^\[\*(\d)\]$/
    [:mult, $1.to_i]
  when /^\[\/(\d)\]$/
    [:div, $1.to_i]
  when /^\[(\d)->(\d)\]/
    [:gsub, $1.to_i, $2.to_i]
  when "[oct]"
    [:oct]
  when "[bksp]"
    [:bksp]
  else
    raise "unexpected button '#{str}'"
  end
end

def exec_button(button, value)
  new_value = case button
  in [:push, digit]
    "#{value}#{digit}".to_i
  in [:mult, digit]
    value * digit
  in [:div, digit]
    value / digit
  in [:gsub, from, to]
    value.to_s.tr(from.to_s, to.to_s).to_i
  in [:oct]
    value.to_s(8).to_i
  in [:bksp]
    value.to_s.chop.to_i
  else
    raise "unexpected button '#{button.inspect}'"
  end

  if new_value > 9999
    value
  else
    new_value
  end
end

def assert_equal(expected, actual)
  if expected == actual
    print "."
  else
    raise "assertion failed: expected #{expected.inspect}, actual #{actual.inspect}"
  end
end

assert_equal 3, exec_button([:push, 3], 0)
assert_equal 33, exec_button([:push, 3], 3)
assert_equal 0, exec_button([:mult, 11], 0)
assert_equal 1353, exec_button([:mult, 11], 123)
assert_equal 16, exec_button([:div, 7], 118)
assert_equal 2, exec_button([:div, 7], 16)
assert_equal 808, exec_button([:gsub, 1, 8], 101)
assert_equal 8, exec_button([:gsub, 0, 8], 8)
assert_equal 173, exec_button([:oct], 123)
assert_equal 255, exec_button([:oct], 173)
assert_equal 2, exec_button([:bksp], 26)
assert_equal 0, exec_button([:bksp], 2)
assert_equal 0, exec_button([:bksp], 0)
assert_equal 8192, exec_button([:mult, 2], 4096)
assert_equal 8192, exec_button([:mult, 2], 8192)
puts

buttons = File.read(ARGV.first).split.map { parse_button(it) }

results = [0]
at_most_3_presses_results = nil
(0..).each do |i|
  prev_results = results
  results = results.flat_map do |value|
    buttons.map { |button| exec_button(button, value) }
  end.uniq

  at_most_3_presses_results = results if i == 2

  break if results == prev_results
end

puts "Part 1: #{at_most_3_presses_results.sum}"
puts "Part 2: #{results.sum}"

