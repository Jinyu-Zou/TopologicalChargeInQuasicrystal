function mag=mag_clc(vec,G,r,k)
x=r(1);
y=r(2);
ma=vec.*exp(1i*(k(:,1)+G(:,1))*x+1i*(k(:,2)+G(:,2))*y);
mag=sum(ma)   ; 
end