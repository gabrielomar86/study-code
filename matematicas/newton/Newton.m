function Newton(Fx,A,Num)

resp(:,:) = 0;
I         = 0;
dif       = diff(Fx);
dif1      = inline(dif);

fun =  inline(Fx);

while (I < Num)
    I = I + 1;
    
    fXn  = fun(A);
    fpxn = dif1(A);
    if fpxn ~= 0
        Xn1  = A - (fXn / fpxn);
    else
    end
    
    Xn1Xn = Xn1 - A;
   
    %fprintf('\n');
    %fprintf('Xn=%f  f(Xn)=%f  f"(Xn)=%f  Xn+1 =%f  Xn+1 - Xn=%f \n', A, fXn, fpxn, Xn1, Xn1Xn);
    resp(I,1) = A;
    resp(I,2) = fXn;
    resp(I,3) = fpxn;
    resp(I,4) = Xn1;
    resp(I,5) = Xn1Xn;
    
    A = Xn1;
end
 
%Grabamos en archivo *.mat
save(fullfile(fileparts(mfilename('fullpath')),'respuestasNewton.mat'),'resp');
