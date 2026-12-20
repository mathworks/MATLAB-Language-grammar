% SYNTAX TEST "source.matlab"  "Function handle whitespace: https://github.com/mathworks/MATLAB-Language-grammar/issues/58"
f = @sin;
%   ^ keyword.operator.storage.at.matlab
f = @    sin;
%   ^ keyword.operator.storage.at.matlab
f = @     sin;
%   ^ keyword.operator.storage.at.matlab
f = @          sin;
%   ^ keyword.operator.storage.at.matlab
f = @						sin;
%   ^ keyword.operator.storage.at.matlab
g = @
%   ^ - keyword.operator.storage.at.matlab
