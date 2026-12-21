clear; clc; close all;

% Prices
pshirt = 22; 
pskirt = 40; 
ptie = 15; 
pshoe = 50;

shirts = input('How many shirts: ');
skirts = input('How many skirts: ');
ties = input('How many ties: ');
shoes = input('How many pairs of shoes: ');

subtotal = (shirts * pshirt) + (skirts * pskirt) + (ties * ptie) + (shoes * pshoe);

if subtotal > 200
    discount = 0.15; 
elseif subtotal > 100
    discount = 0.10; 
elseif subtotal > 50
    discount = 0.05; 
else
    discount = 0.00; 
end

total = subtotal * (1 - discount);

fprintf('----------------------------\n');
fprintf('Subtotal:   $%.2f\n', subtotal);
fprintf('Discount:   %d%%\n', discount * 100);
fprintf('Total:      $%.2f\n', total);