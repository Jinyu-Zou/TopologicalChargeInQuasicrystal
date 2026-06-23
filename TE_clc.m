function [TE_eig,TE_vec]=TE_clc(f,G,k)
NG=length(G);

THETA_TE = zeros(NG);
TE_vec=zeros(NG);
fprintf('k=');
fprintf('%10.4f', k);
fprintf('\n');
for i = 1:NG
   for j = 1:NG                             
     THETA_TE(i,j) = f(i,j) * dot(k+G(i,:),k+ G(j,:));
    end
end
[TE_vec,TE_eig] =eig(THETA_TE);
TE_eig=diag(TE_eig);
end