pkg load fuzzy-logic-toolkit
clear
clc

fis = build_system();

while true
    comida  = input('Qual é a sua nota para a Comida? (0-10): ');
    servico = input('Qual é a sua nota para o serviço? (0-10): ');

    if comida>=0 && comida<=10 && servico>=0 && servico<=10
        break
    else
        disp('Valores devem estar entre 0 e 10')
    end
end

g_proc  = tip_procedural(comida,servico);
g_fuzzy = evalfis([comida servico],fis);

fprintf('\nGorjeta procedural: %.2f %%\n', g_proc);
fprintf('Gorjeta fuzzy: %.2f %%\n', g_fuzzy);

% gráfico dependente do input
surface_plot(fis, comida, servico)
plot_result(fis, comida, servico)
