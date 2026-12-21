clear; clc; close all;

fprintf('Prime numbers between 3 and 101 are: ');

for x = 3 : 1 : 101
    prime = true;

    for i = 2 : 1 : x - 1
        if (rem(x, i) == 0)
            prime = false;
            break;
        end
    end

    if (prime == true)
        fprintf('%d ', x);
    end
end