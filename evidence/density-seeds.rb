# Emit quaternary conference phases in the release verifier's file format.
# Inputs are negative positions in published cyclic difference families.
require 'prime'
require 'fileutils'

gs_sets = {
  37 => [[1,2,3,4,6,7,8,11,14,16,17,18,22,24,25,27,28,32],
         [1,3,6,8,12,15,19,20,21,23,24,26,27,28,30,32,33,35],
         [1,5,8,9,14,16,17,18,19,20,21,23,28,29,32,36],
         [0,4,5,6,10,12,13,24,25,27,31,32,33]],
  41 => [[2,4,7,8,10,12,13,14,16,19,20,23,24,26,30,32,35,36,38,40],
         [3,4,8,9,10,12,16,19,21,23,24,26,27,28,30,34,35,36,39,40],
         [4,5,6,7,9,13,14,20,21,27,28,32,34,35,36,37],
         [8,9,11,12,13,15,18,20,21,23,26,28,29,30,32,33]],
  43 => [[1,3,5,9,11,13,14,16,17,21,23,24,25,28,31,33,35,36,37,39,41],
         [4,5,6,9,14,15,16,17,18,19,21,23,30,31,32,33,35,36,40,41,42],
         [0,1,3,4,6,7,8,10,14,15,20,23,28,29,33,35,36,37,39,40,42],
         [0,1,4,5,6,14,17,20,23,26,29,37,38,39,42]]
}
doptimal = {
  59 => [[1], [0,2,3,5,6,8,9,10,13,15,16,17,19,23,25,26,27,29,30,34,38,39,41,43,44,45,53,56],
          [0,1,2,3,5,7,8,10,12,13,19,20,22,24,28,32,33,37,38,44,45,51]],
  103 => [[1,46,56], [2,4,8,10,12,14,17,19,30,33,42,44,47,51,60,62],
           [1,2,3,14,20,21,30,33,38,40,42,44,53,60]],
  131 => [[1,53,58,61,89], [0,1,12,14,18,22,27,29,33,36,38,42,44],
           [2,4,8,11,12,17,22,33,36,38,42]]
}
doptimal.each do |v,(group,first,second)|
  raise unless v.prime? && v % 4 == 3
  residues = (1...v).map { |x| x*x % v }.uniq
  donors = [first,second].map { |reps| reps.product(group).map { |x,h| x*h % v }.uniq }
  gs_sets[v] = [residues,residues,*donors]
end

require_relative 'density-quartic'
gs_sets.merge!(DensityQuartic.gs_sets)

def correlation(word, lag)
  word.each_index.sum { |i| word[i] * word[(i+lag) % word.size] }
end

# (x + iy)/(1+i) for signs x,y, encoded as the exponent of i.
phase = {[1,1]=>'0', [-1,1]=>'1', [-1,-1]=>'2', [1,-1]=>'3'}
dir = ARGV.fetch(0)
FileUtils.mkdir_p(dir)
gs_sets.each do |v,sets|
  a,b,c,d = sets.map { |set| Array.new(v) { |i| set.include?(i) ? -1 : 1 } }
  raise "bad skew inputs" unless [a,b].all? { |s| s[0]==1 && (1...v).all? { |i| s[i]==-s[-i] } }
  raise "bad difference family" unless (1...v).all? { |lag| [a,b,c,d].sum { |w| correlation(w, lag) }.zero? }
  n=2*v
  File.open(File.join(dir,"seed-#{n}.txt"),'w') do |file|
    n.times do |row|
      file.puts Array.new(n) { |col|
        next '.' if col==row
        i,j=row%v,col%v
        delta=(j-i)%v
        reflected=c[(-i-j)%v]
        xy=case [row/v,col/v]
           when [0,0] then [a[delta], b[-delta]]
           when [0,1] then [reflected, -d[delta]]
           when [1,0] then [-reflected, d[-delta]]
           when [1,1] then [a[delta], b[delta]]
           end
        phase.fetch(xy)
      }.join
    end
  end
end
