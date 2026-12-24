function aprox=FuncionTrapecio(f,a,b,n)
    
    text = 'f(x)dx != ';
    text2 = 'f(x)dx != h/2 [ f(a) + ';
    text3 = 'f(x)dx != ';
   
    %para que la funcion dependa de x
    f = inline(f);

    h = (b-a) / n;
    %forma la respuesta con numeros
    text = [text , num2str(h)];
    text = [text , '/2'];
    text = [text , ' [ f('];
    text = [text , num2str(a)];
    text = [text , ') + '];    
    %Continuacion
    text3 = [text3,num2str(h/2)];
    text3 = [text3,' [ '];
    text3 = [text3,num2str(f(a))];
    text3 = [text3,' + '];
    
    aprox = f(a) + f(b);

    for i = 1 : n-1
        
        x = a + i * h;

        %forma la respuesta con letras
        text2=[text2 , '2 f(a + '];
        text2=[text2 , num2str(i)];
        text2=[text2 , 'h) + '];
        
        %forma la respuesta con numeros
        text = [text , '2 f('];
        text = [text , num2str(x)];
        text = [text , ') + '];
        

        calc = 2 * f(x);

        %Continuacion
        text3 = [text3,num2str(calc)];
        text3 = [text3,' + '];

        aprox = aprox + calc;
    end
    aprox = (h/2) * aprox;
    
    %forma la respuesta con letras
    text2=[text2 , 'f(b) ]'];    
    
    %forma la respuesta con numeros
    text = [text,' f('];
    text = [text , num2str(b)];
    text = [text , ') ]'];
    
    %Continuacion
    text3 = [text3, num2str(f(b))];
    text3 = [text3,'] = '];
    text3 = [text3,num2str(aprox)];    

    %Grabamos en archivo *.mat
    save(fullfile(fileparts(mfilename('fullpath')),'respuestas.mat'),'text','text2','text3');
