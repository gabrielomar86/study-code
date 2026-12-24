function aprox=Biseccion(Fx,A,B,Num)

resp(:,:) = 0;
I=0;
G=0;
Cp=0;
FX2 = 0;
FX3 = 0;


%fprintf('\t\tMétodo de Bisección\n\n');
%Fx   = input('\nDigite la Función: ','s');
%A    = input('\nDigite el Valor de A: ');
%B    = input('\nDigite el Valor de B: ');
%Num  = input('\nDigite el Número de Iteraciones: ');

fprintf('\n\n');
fun = inline(Fx);
fx1 =  fun(A);
fxs =  fun(B);
if fx1*fxs > 0
    %fprintf('\n\nNo existen Raíces en esta Ecuación');  
    errordlg({'No existen Raíces en esta Ecuación....!!!'},'Mensaje de error');
else
    while (I<Num)
        fx1 =  fun(A);
        fxs =  fun(B);        
        I = I + 1;
        Xr = (A + B) / 2;
        FXr = fun(Xr);
        aux = fx1*FXr;
        if  aux < 0
            FX2 = aux;
        else
            FX2 = 0;
            if aux > 0
                FX3 = aux;
            else
                FX3 = 0;
            end
        end
        %fprintf('\n');
        %fprintf('X1=%.8f  Xs=%.8f  f(X1)=%.8f  F(Xs)=%.8f  Xr=%.8f  F(Xr)=%.8f  F(X1)=%.8f  F(Xr)=%.8f\n',A,B,fx1,fxs,Xr,FXr, FX2, FX3);
        resp(I,1) = A;
        resp(I,2) = B;
        resp(I,3) = fx1;
        resp(I,4) = fxs;
        resp(I,5) = Xr;
        resp(I,6) = FXr;
        resp(I,7) = FX2;
        resp(I,8) = FX3;
        if FX3 > 0
            A = Xr;
        end
        if FX2 < 0
            B = Xr;
        end
        FX2 = 0;
        FX3 = 0;
    end
end
 
%Grabamos en archivo *.mat
save(fullfile(fileparts(mfilename('fullpath')),'respuestasBiseccion.mat'),'resp');
