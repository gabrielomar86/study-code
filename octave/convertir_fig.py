# Convierte una ventana .fig de GUIDE (MATLAB) a un .fig que Octave puede abrir.
# Uso: python3 convertir_fig.py entrada.fig salida.fig   (requiere scipy)
import scipy.io as sio, numpy as np, sys, warnings, os
warnings.filterwarnings('ignore')
from scipy.io.matlab import MatlabFunction, MatlabOpaque
E=np.zeros((0,0))
KEEP={'figure':{'Units','Color','Colormap','MenuBar','Name','NumberTitle','Position','Resize','Tag','PaperPosition','ToolBar'},
'uicontrol':{'Units','BackgroundColor','ForegroundColor','FontName','FontSize','FontWeight','FontAngle','HorizontalAlignment','Position','String','Style','Tag','Value','Max','Min','Enable','Visible'},
'axes':{'Units','Position','Tag','Color','XColor','YColor','ZColor','FontSize','Visible','XTick','YTick','Box'},
'uitable':{'Units','Position','Tag','ColumnName','ColumnWidth','RowName','FontSize','BackgroundColor','Data'},
'uipanel':{'Units','Position','Tag','Title','BackgroundColor','ForegroundColor','FontSize','FontName','BorderType'}}
name=os.path.splitext(os.path.basename(sys.argv[1]))[0]
def conv(e):
    t=str(e['type'][0]); p=e['properties'][0,0]; out={}
    for k in p.dtype.names or ():
        v=p[k]
        if t in KEEP and k in KEEP[t] and not isinstance(v,(MatlabFunction,MatlabOpaque)):
            if k=='FontAngle' and v.size and v[0]=='oblique': v='italic'
            # Octave cuenta bytes UTF-8: cada tilde necesita un espacio extra al final
            if isinstance(v,np.ndarray) and v.dtype.kind=='U' and v.size==1:
                t0=str(v[0]); v=t0+' '*(len(t0.encode('utf-8'))-len(t0))
            out[k]=v
        if k=='Callback' and p['Tag'].size:
            out['Callback']="%s('%s_Callback',gcbo,[],guidata(gcbo))"%(name,p['Tag'][0])
    kids=[]
    c=e['children']
    if c.size and c.dtype.names:
        for i in np.ndindex(c.shape):
            if str(c[i]['type'][0]) in KEEP: kids.append(conv(c[i]))
    if kids:
        ch=np.empty((len(kids),1),dtype=[(n,object) for n in('type','handle','properties','children','special')])
        for i,k in enumerate(kids):
            for n in k: ch[i,0][n]=k[n]
    else: ch=E
    return dict(type=t,handle=float(np.ravel(e['handle'])[0]),properties=out,children=ch,special=E)
r=sio.loadmat(sys.argv[1])['hgS_070000'][0,0]
sio.savemat(sys.argv[2],{'hgS_070000':conv(r)},long_field_names=True)
