lines = File.readlines(ARGV.first).map(&:strip)

individual_barcodes = lines.map { it.sub(/\?+$/, "") }.map(&:chars)
giant_barcode = lines.join.sub(/\?+$/, "").chars

def minimum_instructions(barcode)
  if barcode.length <= 1
    1
  else
    low = (barcode.uniq - [??]).length
    (low...barcode.length).find do |len|
      chunks = barcode.each_slice(len).to_a
      columns = chunks[0].zip(*chunks[1..]).all? { |col| (col.uniq - [??, nil]).length <= 1 }
    end || barcode.length
  end
end

total_instructions = individual_barcodes.sum { minimum_instructions(it) }
giant_instructions = minimum_instructions(giant_barcode)

puts "Part 1: #{total_instructions}"
puts "Part 2: #{giant_instructions}"
