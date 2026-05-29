format long
syms x
f = cos(x);%funcion a evaluar
p0 = 0.5;%valor de p0
p1 = pi/4;%valor de p1

[root iter] = Msecante(p0,p1,0.0001,20,f) %evaluar la f con 0.0001 de tolerancia y en menos de 20 iter

function [root iter] = Msecante(p0,p1,tol,i_max,f)
i=2; %inicializamos en contador en 2
q0 = double(subs(f,p0)); %la funcion subs evalua una funcion en un punto dado, la funcion double retorna el valor en formato double
q1 = double(subs(f,p1));

while i<= i_max
    p = p1-((q1*(p1-p0))/(q1-q0)) %formula
    if (abs(p-p1) <tol) % si el error absoluto es menor a la tolerancia, acaba la ejecucion
        root = p;
        iter = i;
        fprintf('Algoritmo ejecutado con exito');
        break;
    end
    i=i+1;
    %seteamos valores para la proxima iteracion
    p0 = p1;
    q0 = q1;
    p1 = p;
    q1 = double(subs(f,p));
end

fprintf('El metodo ha fallado :"v');
    
end