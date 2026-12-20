% SYNTAX TEST "source.matlab"  "Nested function call with anonymous function: https://github.com/mathworks/MATLAB-Language-grammar/issues/96"

classdef Foo
    methods
        function test()
            foo(bar(@(x) x));
%                   ^^^^^^ meta.function.anonymous.matlab
%                         ^^ - meta.function.anonymous.matlab
%                         ^ meta.function-call.parens.matlab meta.function-call.parens.matlab punctuation.section.parens.end.matlab
%                          ^ meta.function-call.parens.matlab punctuation.section.parens.end.matlab
%                           ^ - meta.function-call.parens.matlab
        end
%       ^^^ meta.class.matlab meta.methods.matlab meta.function.matlab storage.type.function.end.matlab
    end
%   ^^^ meta.class.matlab meta.methods.matlab keyword.control.end.methods.matlab

    methods

    end
%   ^^^ meta.class.matlab meta.methods.matlab keyword.control.end.methods.matlab
end
% <-- meta.class.matlab storage.type.class.end.matlab

function test2()
    foo(bar(baz(@(x) x)));
%               ^^^^^^ meta.function.anonymous.matlab
%                     ^^^ - meta.function.anonymous.matlab
%                        ^ - meta.function-call.parens.matlab
    a = foo(bar(@(x) x), 2);
%               ^^^^^^ meta.function.anonymous.matlab
%                     ^^^^^ - meta.function.anonymous.matlab
%                        ^ meta.function-call.parens.matlab constant.numeric.decimal.matlab
%                          ^ - meta.function-call.parens.matlab
    b = foo(@(x) (x + 1) * 2);
%           ^^^^^^^^^^^^^^^^ meta.function.anonymous.matlab
%                ^ punctuation.section.group.begin.matlab
%                      ^ punctuation.section.group.end.matlab
%                           ^ - meta.function.anonymous.matlab
%                           ^ punctuation.section.parens.end.matlab
    c = {@(x) x, @(y) y};
%                      ^ - meta.function.anonymous.matlab
%                      ^ punctuation.section.braces.end.matlab
end
% <-- meta.function.matlab storage.type.function.end.matlab
