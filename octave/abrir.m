% Abre en GNU Octave una de las ventanas del repositorio.
%   abrir('trapecios')   abrir('biseccion')   abrir('newton')
%   abrir('raphson')     abrir('lagrange')    abrir('derivada')
%   abrir('principal')
function h = abrir (nombre)
  aqui = fileparts (mfilename ('fullpath'));
  raiz = fileparts (aqui);
  op = {'principal', 'integral',             'ventanas',          'Principal';
        'trapecios', 'integral',             'ventanas',          'Trapecios';
        'biseccion', 'matematicas/biseccion','ventanas',          'BiseccionGraf';
        'newton',    'matematicas/newton',   'ventanas',          'NewtonGraf';
        'derivada',  'matematicas/integral', 'ventanas-derivada', 'Trapecios';
        'raphson',   'metodos-numericos',    'ventanas',          'NewtonRhapson';
        'lagrange',  'metodos-numericos',    'ventanas',          'Lagrange'};
  i = find (strcmp (op(:,1), nombre));
  if (isempty (i))
    error ('Ventana desconocida. Opciones: %s', strjoin (op(:,1)', ', '));
  end
  warning ('off', 'Octave:legacy-function');
  warning ('off', 'Octave:possible-matlab-short-circuit-operator');
  addpath (aqui);
  addpath (fullfile (raiz, op{i,2}));
  addpath (fullfile (aqui, op{i,3}));   % primero, para usar el .fig convertido
  h = feval (op{i,4});
  movegui (h, 'center');
end
