disp(' METODO DE LA BISECCION ');
disp(' ---------------------- ');
f= '-0.4*x^2+2.2*x+4.7';%input('INGRESE FUNCION: ','s');
xai=input('INGRESE LIMITE INFERIOR DEL INTERVALO: ');
xbi=input('INGRESE LIMITE SUPERIOR DEL INTERVALO: ');
tol=input('INGRESE PORCENTAJE DE ERROR: ');
f = inline(f);
i = 1;
ea(1)=100;
if f(xai) * f(xbi) < 0
    xa(1)=xai;
    xb(1)=xbi;
    xr(1)=(xa(1)+xb(1))/2;
    fprintf('It. Xa Xr Xb Error aprox \n');
    fprintf('%2d \t %11.7f \t %11.7f \t %11.7f \n',i,xa(i),xr(i),xb(i));
    while abs(ea(i)) >= tol,
        if f(xa(i))*f(xr(i))< 0
            xa(i+1)=xa(i);
            xb(i+1)=xr(i);
        end
        if f(xa(i))*f(xr(i))> 0
            xa(i+1)=xr(i);
            xb(i+1)=xb(i);
        end
        xr(i+1)=(xa(i+1)+xb(i+1))/2;
        ea(i+1)=abs((xr(i+1)-xr(i))/(xr(i+1))*100);
        fprintf('%2d \t %11.7f \t %11.7f \t %11.7f \t %7.3f \n',...
        i+1,xa(i+1),xr(i+1),xb(i+1),ea(i+1));
        i=i+1;
    end
else
    fprintf('No existe una raíz en ese intervalo');
end