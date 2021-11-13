function [out, out2] = My_distfcm(center, data,w_center,y)


out = zeros(size(center, 1), size(data, 1));
out2 = zeros(size(w_center, 1), size(y, 1));
% fill the output matrix

if size(center, 2) > 1,
    for k = 1:size(center, 1),
	 out(k, :) = sqrt(sum(((data-ones(size(data, 1), 1)*center(k, :)).^2)'));
    end
else	% 1-D data
    for k = 1:size(center, 1),
	out(k, :) = abs(center(k)-data)';
    end
end
if size(w_center, 2) > 1,
    for k = 1:size(w_center, 1),
	out2(k, :)= sqrt(sum(((y-ones(size(data, 1), 1)*w_center(k, :)).^2)'));
    end
else	% 1-D data
    for k = 1:size(w_center, 1),
	out2(k, :) = abs(w_center(k)-y)';
    end
end