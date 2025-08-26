clc
clear
A=28;     a=20;                  %原子质量和厚度
r=((1-A)/(1+A))^2   
Q=[0 0 0 0 0 0 0 0 0 0 0 0 0 ]   %能量计数器
P=[0 0 0 0 0 0 0]                  %角度计数器
gu=0;ch=0; s=0;                 %方差项和穿透率
for i=1:10000000                   %中子个数
    z=0;                         %初始位置
    E=3;                         %初始能量
    W=1;                         %初始权重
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
        if z~=0                 %消除首次碰撞及末次碰撞
        W=W*S/T;                %新权重
        c=rand()*2-1;           %质心系散射角
        E=E*((1+r)+(1-r)*c)/2;  %碰撞后新能量
        L=(1+A*c)/(1+A^2+2*A*c)^(1/2);  %散射后地面系角度 
        u=u*L+sin(acos(u))*sin(acos(L))*cos(rand()*2*pi);
        end
        if W<=1e-3 
            E=0;
        end
        l=-log(rand())/T;    %输运距离
        z=z+l*u;             %新位置
    end
    
    if z>a&&E>0.001             %记录输出中子信息
        s=s+W;
        if E<3;
        Q(floor(E/0.3)+1)=Q(floor(E/0.3)+1)+W;
        elseif E==3
                Q(10)=Q(10)+W;
        end
        U=acos(u)*(-1)^(rand());
         if  U>=pi/3&&U<pi/2
            P(1)=P(1)+W;
        elseif U>=pi/6&&U<pi/3
            P(2)=P(2)+W;
        elseif U>0&&U<pi/6
             P(3)=P(3)+W;
        elseif U==0
             P(4)=P(4)+1;
        elseif U>=-pi/6&&U<0
            P(5)=P(5)+W;
        elseif U>=-pi/3&&U<-pi/6
             P(6)=P(6)+W;
        elseif U>=-pi/2&&U<-pi/3
             P(7)=P(7)+W;
         end   
        gu=gu+W^2;
    end
end
for j=1:10      %计算穿透率
    ch=ch+Q(j);
end
ch=ch/i
fangcha=(gu-ch^2)/i       %计算方差
