% Derivada simbólica de una función escrita como texto, por ejemplo 'x^2'.
% El código original usa diff('x^2'), que en MATLAB resolvía Symbolic Math
% Toolbox. En Octave lo hace el paquete symbolic.
function d = diff (f, varargin)
  if (isempty (which ('sym')))
    pkg load symbolic
  end
  d = strrep (char (diff (sym (f), varargin{:})), '**', '^');
end
