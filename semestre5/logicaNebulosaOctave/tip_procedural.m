function g = tip_procedural(comida,servico)

media = (comida + servico)/2;

if media < 4
    g = 5;
elseif media < 7
    g = 10;
else
    g = 15;
end

end
