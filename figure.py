"""Two norm functions on a single affine line, drawn in vector format."""
from math import sqrt
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor

def render(path):
    c = Canvas(str(path), pagesize=(465, 126))
    teal, ink, muted, faint = map(HexColor, ['#00695D','#152F43','#506579','#CDDDDF'])
    X = lambda x: 134 + 54*x
    Y = lambda y: 61 + 22*y
    a = sqrt(2)
    c.setStrokeColor(faint)
    c.setLineWidth(.6)
    for y in (-2,0,2):
        c.line(21,Y(y),247,Y(y))
        c.setFillColor(muted)
        c.setFont('Helvetica',8)
        c.drawRightString(16,Y(y)-2.5,str(y))
    for x in (-a,0,a):
        c.line(X(x),8,X(x),117)
    def parabola(l,r,s,color):
        c.setStrokeColor(color)
        c.setLineWidth(2.2)
        y = lambda t: s*(t*t-2)
        c.bezier(X(l), Y(y(l)), X(l+(r-l)/3), Y(y(l)+2*s*l*(r-l)/3),
                 X(r-(r-l)/3), Y(y(r)-2*s*r*(r-l)/3), X(r),Y(y(r)))
    parabola(-2.07,2.07,1,ink)
    parabola(-a,a,-1,teal)
    c.setFont('Helvetica',8)
    c.setFillColor(muted)
    c.drawString(249,58,'a')
    c.setFont('Helvetica',9)
    c.drawString(138,50,'0')
    for sign,col in ((1,teal),(-1,ink)):
        c.setFillColor(col)
        c.circle(X(0),Y(2*sign),3.2,stroke=0,fill=1)
    c.setFillColor(muted)
    c.setFont('Helvetica-Bold',8)
    c.drawString(278,103,'A SLICE THROUGH THE TWO GRAPHS')
    for y,col,label in [(79,teal,'Absolute norm    | a² - 2 |'), (58,ink,'Field norm           a² - 2')]:
        c.setStrokeColor(col)
        c.line(278,y+3,297,y+3)
        c.setFont('Helvetica-Bold',10)
        c.setFillColor(col)
        c.drawString(304,y,label)
    c.setFillColor(muted)
    c.setFont('Helvetica',9)
    c.drawString(278,33,'At zero the values differ by four.')
    c.drawString(278,19,'The curves agree outside the two roots.')
    c.save()
