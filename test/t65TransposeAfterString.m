% SYNTAX TEST "source.matlab"  "Transpose after string: https://github.com/mathworks/MATLAB-Language-grammar/issues/65"
a = struct("Bla"', "bla"');
%          ^^^^^ string.quoted.double.matlab
%               ^ keyword.operator.transpose.matlab
%               ^ -string.quoted.single.matlab
%                ^^ -string
%                  ^^^^^ string.quoted.double.matlab
%                       ^ keyword.operator.transpose.matlab
%                        ^^ -string

"a"''
% <--- string.quoted.double.matlab
%  ^^ keyword.operator.transpose.matlab
%  ^^ -string

x = "a"'; y = 'b';
%      ^ keyword.operator.transpose.matlab
%       ^^^^^^ -string
%             ^^^ string.quoted.single.matlab

x = 'it''s';
%   ^^^^^^^ string.quoted.single.matlab
%      ^^ constant.character.escape.matlab

x = ['a' 'b'];
%    ^^^ string.quoted.single.matlab
%        ^^^ string.quoted.single.matlab

x = "it's" + "say ""hi""";
%   ^^^^^^ string.quoted.double.matlab
%      ^ -keyword.operator.transpose.matlab
%                 ^^ constant.character.escape.matlab
