% SYNTAX TEST "source.matlab"  "WhileCondition: https://github.com/mathworks/MATLAB-Language-grammar/issues/46"

while strcmp("text1", 'text2')
% <----- keyword.control.while.matlab
%     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.while.declaration.matlab
%     ^^^^^^ entity.name.function.matlab
%            ^^^^^^^ string.quoted.double.matlab
%                     ^^^^^^^ string.quoted.single.matlab
end
% <--- keyword.control.end.while.matlab

while ~strcmp("text1", 'text2'), x = 1; end
% <----- keyword.control.while.matlab
%      ^^^^^^ entity.name.function.matlab
%             ^^^^^^^ string.quoted.double.matlab
%                      ^^^^^^^ string.quoted.single.matlab
%                                       ^^^ keyword.control.end.while.matlab
