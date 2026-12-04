d=Hash.new(0)
File.readlines(ARGV[0]).each{|l|d[l.to_i]+=1}
F,S,T,*,t,s,f=*(d.sort_by{|_,v|v}.to_h.keys)
puts"m:#{f*s*t},l:#{F*S*T}"