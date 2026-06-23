%»ùÊ¸
function [psi1,psi2]=base(f,G,sec,ser,m,n)
    k=[0,0];
    [~,TE_vec]=TE_clc(f,G,k);
    zhu0=TE_vec(ser,sec);
    psi1=(zhu0(:,m)+1i*zhu0(:,n))/sqrt(2);
    psi2=(zhu0(:,m)-1i*zhu0(:,n))/sqrt(2);
end