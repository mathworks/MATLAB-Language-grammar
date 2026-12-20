% SYNTAX TEST "source.matlab"  "Format specifier flags: https://github.com/mathworks/MATLAB-Language-grammar/issues/97"
fprintf('% 8.2e\n', x);
%        ^^^^^^ constant.character.escape.matlab

fprintf('%+8.2e\n', x);
%        ^^^^^^ constant.character.escape.matlab

fprintf('%-+08.3f|', x);
%        ^^^^^^^^ constant.character.escape.matlab

fprintf('%#o %#x', x, y);
%        ^^^ constant.character.escape.matlab
%            ^^^ constant.character.escape.matlab

fprintf('%*.*f', 6, 2, x);
%        ^^^^^ constant.character.escape.matlab

fprintf('%2$s %1$s', a, b);
%        ^^^^ constant.character.escape.matlab
%             ^^^^ constant.character.escape.matlab

fprintf('%12.10f', x);
%        ^^^^^^^ constant.character.escape.matlab

fprintf('100%% done');
%           ^^ constant.character.escape.matlab