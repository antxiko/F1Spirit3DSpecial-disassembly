"""GIF de la parada en boxes: entrada provocada como la hace el juego (0xC020 = 1, 0xC44E = 24,
carr3a 0x27C9-0x27D0) en una carrera del GP; luego el menu (carr3b 0x6D25) con un guion de teclas."""
import sys,pickle; sys.path.insert(0,'tools')
from gif import carga, guarda
from foto import foto
from PIL import Image
m=carga('work/run/boxes_ini.pkl')
ESP,ARR,ABA=0xFE,0xDF,0xBF
# (cuadro, tecla): tras el menu (~cuadro 600)
guion=[]
t=620
for tec in [ESP,ABA,ESP,ABA,ABA,ABA,ABA,ABA,ESP,ESP,ABA,ESP]:   # ala del., ala tras., 5 abajo: neumatico (submenu), seco, abajo: OK
    guion.append((t,tec)); t+=20
fin=t+900
ACEL=t+300   # tras los arreglos: el espacio acelera para salir (carr3b 0x6EED)
fotos=[]; teclas=dict()
for (c,k) in guion:
    for d in range(4): teclas[c+d]=k
for c in range(10**5):
    m.maq.teclado[8]=teclas.get(c,ESP if c>=ACEL else 0xFF)
    if c>=ACEL and m.mem[0xC00F]!=4 and 'vuelta' not in teclas: teclas['vuelta']=c; print('carrera otra vez en',c); fin=min(fin,c+240)
    if c>=fin: break
    if c%4==0: fotos.append(foto(m).resize((512,424),Image.NEAREST))
    if c in (700,800,900): foto(m).save('work/boxes_g%d.png'%c)
    m.cuadro(1)
print('C020',m.mem[0xC020],'C00F',m.mem[0xC00F],'C026',m.mem[0xC026])
guarda(fotos,'work/img/boxes.gif',4)
foto(m).save('work/boxes_fin.png')
