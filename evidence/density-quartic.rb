# Negative sets of first rows, with the two skew rows first.
# Seed references and the character proof are in the paper and audit/PRIOR-ART.md.
module DensityQuartic
  module_function

  def cyclotomic_union(prime, generator, index, classes)
    classes.flat_map do |i|
      ((prime - 1) / index).times.map { |j| generator.pow(i + index*j, prime) }
    end
  end

  def gs_sets
    sets = {}
    [61, 157, 181].each do |v|
      g = v == 157 ? 5 : 2
      # Signs of the real and imaginary parts of (1+i)*chi.
      a = cyclotomic_union(v, g, 4, [1, 2])
      b = cyclotomic_union(v, g, 4, [2, 3])
      case v
      when 61
        c = cyclotomic_union(v, g, 12, [0, 2, 3, 5, 6])
        d = c.map { |x| 8*x % v }
      when 157
        c = [0] + cyclotomic_union(v, g, 12, [2, 4, 5, 7, 11])
        d = cyclotomic_union(v, g, 12, [1, 3, 4, 5, 6, 11])
      when 181
        c = cyclotomic_union(v, g, 20, [0, 1, 7, 10, 11, 13, 14, 16, 19])
        d = c.map { |x| 32*x % v }
      end
      sets[v] = [a, b, c, d]
    end

    # Djokovic's composite-width cyclic quadruple as transcribed in Sage.
    h = [1, 8, 9, 25, 51, 64, 72, 78, 81, 142, 190, 191, 193, 200, 214]
    positive = [1, 2, 4, 5, 7, 10, 19].map { |r| h.map { |x| r*x % 217 } }
    positive << [31, 62, 124]
    cosets = positive.flat_map { |s| [s, s.map { |x| -x % 217 }] }
    indices = [[0, 3, 5, 7, 8, 11, 12, 14], [1, 3, 4, 7, 9, 11, 12, 15],
               [3, 4, 5, 6, 7, 9, 10, 14, 15], [1, 3, 4, 5, 7, 8, 11, 13, 14]]
    sets[217] = indices.map { |row| row.flat_map { |i| cosets.fetch(i) } }
    sets
  end
end
