function [k,l]=sel(n_idx,TE_vec)

row_norms = sum(abs(n_idx), 2);  % 对每行求和（维度2）

% 找到范数等于1的行
k = find(abs(row_norms - 1) < 1e-10);
%target_columns = n_idx(target_rows, :);

zhu=TE_vec(k,:);
aa=sum(zhu.^2);
cc=sort(aa, 'descend');
l=find(aa>cc(9));
end