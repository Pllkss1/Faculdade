clear all
close all
clc

while true
    comida  = input('Qual é a sua nota para a Comida? (0-10): ');
    servico = input('Qual é a sua nota para o Serviço? (0-10): ');

    if comida>=0 && comida<=10 && servico>=0 && servico<=10
        break
    else
        disp('Valores devem estar entre 0 e 10')
    end
end

g_proc  = tip_procedural(comida,servico);
g_fuzzy = tip_fuzzy(comida,servico);

fprintf('\nGorjeta procedural: %.2f %%\n', g_proc);
fprintf('Gorjeta fuzzy: %.2f %%\n', g_fuzzy);

surface_procedural(comida,servico)
surface_plot(comida,servico)
