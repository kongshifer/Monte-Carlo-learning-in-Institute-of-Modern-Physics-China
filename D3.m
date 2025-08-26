clc
clear
a=20;
p=0;
s=0;
A=28;                            %原子质量
r=((1-A)/(1+A))^2   
Q=[0 0 0 0 0 0 0 0 0 0  ]        %能量计数器
P=[0 0 0 0 0 0 0]                %角度计数器
gu=0;ch=0;
for i=1:1000000                  %中子个数
    z=0;                         %初始位置
    E=3;                         %初始能量
    u=1;                         %初始速度方向
    while(z<a&&z>=0&&E>1e-8)     %中子运动持续条件
        if E<=0.25               %录入能谱数据
            T=0.98; S=0.1;
        elseif E<=0.5
                T=0.8; S=0.2;
        elseif E<=0.75
                T=0.7; S=0.23;
        elseif E<=1
                T=0.62; S=0.25;
        elseif E<=1.25
                T=0.55; S=0.28;
        elseif E<=1.5
                T=0.49; S=0.31;
        elseif E<=1.75
                T=0.45; S=0.29;
        elseif E<=2
                T=0.42; S=0.28;
        elseif E<=2.5
                T=0.41; S=0.28;
        elseif E<=2.75
                T=0.4; S=0.27;
        elseif E<=3
                T=0.37; S=0.26;
        end
       if z~=0
           if rand()>(S/T)
              E=0;
           end
           c=rand()*2-1;          %质心系散射角
           E=E*((1+r)+(1-r)*c)/2;   %碰撞后新能量
           L=(1+A*c)/(1+A^2+2*A*c)^(1/2);  %散射后地面系角度 
           u=u*L+sin(acos(u))*sin(acos(L))*cos(rand()*2*pi);   %散射后新速度方向
       end
       if u>0&&E>0&&z<=a&&z>=0
          p=exp(-T*(a-z)/u);                     %每次碰撞贡献
          s=s+p;
                          %记录输出中子信息
          if E<3                                 %输出能谱数据
              Q(floor(E/0.3)+1)=Q(floor(E/0.3)+1)+p;
          elseif E==3
              Q(10)=Q(10)+p;
          end
      
          U=acos(u)*(-1)^(rand());
          if  U>=pi/3&&U<pi/2
             P(1)=P(1)+p;
          elseif U>=pi/6&&U<pi/3
             P(2)=P(2)+p;
          elseif U>0&&U<pi/6
             P(3)=P(3)+p;
          elseif U==0
             P(4)=P(4)+p;
          elseif U>=-pi/6&&U<0
             P(5)=P(5)+p;
          elseif U>=-pi/3&&U<-pi/6
             P(6)=P(6)+p;
          elseif U>=-pi/2&&U<-pi/3
             P(7)=P(7)+p;
          end                 
       end
       gu=gu+p^2;
       l=-log(rand())/T;    %输运距离
       z=z+l*u;             %新位置
    end
end
for j=1:10                  %计算穿透率
    ch=ch+Q(j);
end
ch=ch/i
fangcha=(gu-ch^2)/i       %计算方差
s=s/i;                    %计数检验器