function FuncionTrapecio(f)
    
    text = 'La derivada de la función " ';
    der  = diff(f);
    dif  = char(der);
    f2   = char(f);
    %forma la respuesta con numeros
    text = [text , char(f2)];
    text = [text , ' " es " '];
    text = [text , dif];
    text = [text , ' "'];
    %text3 = [text3,num2str(aprox)];    
    %Grabamos en archivo *.mat
    save(fullfile(fileparts(mfilename('fullpath')),'respuestas.mat'),'text');
