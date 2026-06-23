%ÈÆÈ¦
function [k,k_num]=path2(N_kp)
    r=0.001;
    k=zeros(N_kp,2);
    theta=linspace(0,2*pi,N_kp);
    k(:,1)=r*cos(theta);
    k(:,2)=r*sin(theta);
     k_num=length(k);
end