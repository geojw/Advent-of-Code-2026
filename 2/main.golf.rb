i=STDIN.read
P="roygbv"
def c i;p=P.size;i.chars.reduce(0){|t,c|x=P.index c;d=(x-t)%p;t+=d==0?p:d}end
puts c(i),c((P[0]+P[1..].reverse).chars.map{|e|e*i.count(e)}.join)