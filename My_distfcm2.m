function [out, out2] = My_distfcm(center, data,w_center,y)
%DISTFCM Distance measure in fuzzy c-mean clustering.
%	OUT = DISTFCM(CENTER, DATA) calculates the Euclidean distance
%	between each row in CENTER and each row in DATA, and returns a
%	distance matrix OUT of size M by N, where M and N are row
%	dimensions of CENTER and DATA, respectively, and OUT(I, J) is
%	the distance between CENTER(I,:) and DATA(J,:).
%
%       See also FCMDEMO, INITFCM, IRISFCM, STEPFCM, and FCM.

%	Roger Jang, 11-22-94, 6-27-95.
%       Copyright 1994-2002 The MathWorks, Inc. 

out = zeros(size(center, 1), size(data, 1));
out2 = zeros(size(w_center, 1), size(y, 1));
% fill the output matrix

if size(center, 2) > 1,
    for k = 1:size(center, 1),
       l= size(data, 1);
	out(k, :) = sqrt(sum((abs(data-ones(l, 1))*center(k, :).^2)'));
    end
else	% 1-D data
    for k = 1:size(center, 1),
	out(k, :) = abs(center(k)-data)';
    end
end
if size(w_center, 2) > 1,
    for k = 1:size(w_center, 1),
        l= size(y, 1);
	out2(k, :) = sqrt(sum((abs(y-ones(l, 1))*w_center(k, :).^2)'));
    end
else	% 1-D data
    for k = 1:size(w_center, 1),
	out2(k, :) = abs(w_center(k)-y)';
    end
end