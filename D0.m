%syms x a w l sum i
clc
clear
n=1e7;
a=3;
l=2.5;
i=0;
sum=0;
while i<n
    x=rand()*a;
    w=rand()*pi;
  if x<=l*sin(w)
    sum=sum+1;
  end
  i=i+1;
end
pai=2*l/(a*sum/n)