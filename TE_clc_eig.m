function TE_eig=TE_clc_eig(f,G,k)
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
TE_eig =eig(THETA_TE);

end