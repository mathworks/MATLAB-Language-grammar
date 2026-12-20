% SYNTAX TEST "source.matlab"  "ShellEscape: https://github.com/mathworks/MATLAB-Language-grammar/issues/98"

!chdir
% <- keyword.operator.shell-escape.matlab
%^^^^^ string.unquoted.shell-command.matlab

    !dir /b
%   ^ keyword.operator.shell-escape.matlab
%    ^^^^^^ string.unquoted.shell-command.matlab

x = 1; !echo hello
%      ^ keyword.operator.shell-escape.matlab
%       ^^^^^^^^^^ string.unquoted.shell-command.matlab

y = 2,!ls -la
%     ^ keyword.operator.shell-escape.matlab
%      ^^^^^^ string.unquoted.shell-command.matlab

if a ~= b
%    ^^ keyword.operator.logical.matlab
%    ^^ - keyword.operator.shell-escape.matlab
end

s = 'hi!'; t = "hi!";
%      ^ string.quoted.single.matlab
%      ^ - keyword.operator.shell-escape.matlab
%                ^ string.quoted.double.matlab
%                ^ - keyword.operator.shell-escape.matlab
