# Construct a finite example from the cyclic tensor formula.
# A digit k denotes i^k. The dot denotes a zero entry.
def read_seed(path)
  rows = File.readlines(path, chomp: true)
  raise 'expected a square seed of order at least two' unless rows.size >= 2 && rows.all? { |r| r.size == rows.size }
  rows.each_with_index.map do |row, i|
    row.chars.each_with_index.map do |entry, j|
      if i == j
        raise 'nonzero diagonal' unless entry == '.'
        nil
      else
        raise 'invalid phase' unless entry.match?(/\A[0-3]\z/)
        Integer(entry)
      end
    end
  end
end

# A tail selects I here and J at its successor. All other sites select W.
# For each pattern of coordinate equalities, keep the W sites of the unique
# supported summand. Enumerating small powers makes the direct check transparent.
def support_table(e)
  full = (1 << e) - 1
  patterns = Array.new(full + 1)
  (0..full).each do |tails|
    heads = ((tails << 1) & full) | (tails >> (e - 1))
    next unless (heads & tails).zero?
    sites = (0...e).reject { |k| (tails | heads)[k] == 1 }
    subset = heads
    loop do
      equal = tails | subset
      raise 'overlapping tensor supports' if patterns[equal]
      patterns[equal] = sites
      break if subset.zero?
      subset = (subset - 1) & heads
    end
  end
  raise 'incorrect support partition' unless patterns[full].nil? && patterns.take(full).all?
  patterns
end

if ARGV == ['--check-support']
  [1, 3, 5, 7, 9, 11].each { |e| support_table(e) }
  puts 'All entry supports partition the off-diagonal masks for e = 1,3,5,7,9,11'
  exit
end

exponent = Integer(ARGV.fetch(0))
abort 'expected a positive odd exponent' unless exponent.positive? && exponent.odd?
seed = read_seed(ARGV.fetch(1))
m = seed.size - 1
border = seed.first.drop(1)
core = Array.new(m) do |i|
  Array.new(m) do |j|
    (seed[i+1][j+1] - border[i] - border[j]) % 4 unless i == j
  end
end
patterns = support_table(exponent)
tuples = (0...m).to_a.repeated_permutation(exponent).to_a
# The first m tuples and the border are the embedded copy. Undo normalization
# on exactly these indices to recover the input in its original phases.
scales = border + Array.new(tuples.size - m, 0)
File.open(ARGV.fetch(2), 'w') do |file|
  file.puts '.' + scales.join
  tuples.each_with_index do |row, i|
    values = tuples.map.with_index do |col, j|
      next '.' if i == j
      equal = 0
      exponent.times { |k| equal |= 1 << k if row[k] == col[k] }
      value = patterns.fetch(equal).sum { |k| core[row[k]][col[k]] }
      ((value + scales[i] + scales[j]) % 4).to_s
    end
    file.puts ((2 + scales[i]) % 4).to_s + values.join
  end
end
actual = File.foreach(ARGV.fetch(2)).take(m + 1).map { |row| row[0, m + 1] }
expected = seed.map { |row| row.map { |phase| phase.nil? ? '.' : phase.to_s }.join }
raise 'principal copy disagrees with seed' unless actual == expected
