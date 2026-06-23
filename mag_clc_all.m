function mag=mag_clc_all(vec,G,k,n_num)

x=linspace(-2.5,2.5,n_num);
y=linspace(-2.5,2.5,n_num);
mag=zeros(n_num);
for i=1:n_num
    for j=1:n_num
        r=[x(i),y(j)];
        mag(i,j)=mag_clc(vec,G,r,k);
    end
end
end