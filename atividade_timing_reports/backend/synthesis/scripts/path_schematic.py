import sys
rpt, pre = sys.argv[1:3]
rows = []
n = 0
on = False
seen = False
for l in open(rpt).read().split('\n'):
    if 'Timing Point' in l:
        n += 1
        on = n == 2
        seen = False
        continue
    if not on:
        continue
    if l.startswith('#') or not l.strip():
        if seen:
            on = False
        continue
    seen = True
    rows.append(l.split())
ch = []
net = None
for r in rows:
    if '(net)' in r:
        net = r[0]
        continue
    inst = r[0].rsplit('/', 1)[0]
    d = dict(inst=inst, cell=r[4], arc=r[2], edge=r[3], load=r[6], trans=r[7], delay=r[8], arr=r[9])
    if ch and ch[-1]['inst'] == inst:
        ch[-1].update(d)
    else:
        d['net'] = net
        ch.append(d)
def emit(f, compact):
    g = []
    for c in ch:
        if compact and g and c['cell'] == 'ADDHX1' and g[-1][0]['cell'] == 'ADDHX1' and g[-1][0]['arc'] == c['arc'] and g[-1][0]['delay'] == c['delay']:
            g[-1].append(c)
        else:
            g.append([c])
    o = ['digraph P {', 'rankdir=LR;', 'node [shape=box,fontname=Helvetica,fontsize=10];', 'edge [fontname=Helvetica,fontsize=8];', 'clk [shape=plaintext,label="clk (porta, relogio ideal)"];']
    for i, x in enumerate(g):
        a, b = x[0], x[-1]
        t = (str(len(x)) + ' x ' if len(x) > 1 else '') + a['cell'] + '\\n' + a['inst'] + ('\\na ' + b['inst'] if len(x) > 1 else '')
        t += '\\n' + a['arc'] + ' ' + a['edge'] + '\\natraso ' + a['delay'] + ' ps' + (' cada' if len(x) > 1 else '') + '\\nchegada ' + b['arr'] + ' ps'
        o.append('g%d [label="%s"];' % (i, t))
    o.append('clk -> g0 [style=dashed,color=blue,label="net clk"];')
    for i in range(1, len(g)):
        p = g[i - 1][-1]
        o.append('g%d -> g%d [label="%s\\n%s fF, %s ps"];' % (i - 1, i, g[i][0]['net'], p['load'], p['trans']))
    open(f, 'w').write('\n'.join(o + ['}']))
emit(pre + '_completo.dot', False)
emit(pre + '_compacto.dot', True)
print(len(ch), 'nos')
