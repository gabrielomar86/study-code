function Condicionamiento(fun,aprox)
%Calculo la 1era. Derivada de la función a procesar

der1 = diff(fun); % Calculo la primera derivada de la función

fun2 = inline(fun) ; % la convierto en función real
der2 = inline(der1); % la convierto en función real

resp = (aprox*der2(aprox))/fun2(aprox);

resp2 = vpa(resp,3);

if resp < 1
    str = 'La función ingresada esta condicionada  : ';
    text = [str , num2str(resp)];
    disp(text);
else
    disp('La función ingresada no esta condicionada...!!!')
end





