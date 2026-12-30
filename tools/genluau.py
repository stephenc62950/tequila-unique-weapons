import re,sys
src=open(sys.argv[1],encoding='utf-8').read()
rows=[]
how_text=[]
TEXT=dict(l.rstrip('\n').split('=',1) for l in open(sys.argv[4],encoding='utf-8'))
assert not any('"' in v or '\\' in v for v in TEXT.values())
SHOP=dict(x.split('=') for x in '''Backdoor Hobo=pawn;Basher Gorse 425=pawn;Bruiser Super400=pawn;Little Cuba Hind=pawn;Dazzler DW-9=premium;Honky Tonk Mustang .357=premium;Iron & Oak WCR1=premium;Nite Raptor K17=premium;Nitepower AZ1200=premium;Star Spangled 556=premium;Vice City Heathen=premium;Woodhatch Longshot=premium;Fincredible Laird 350=hunting;Firebreak SM-69=hunting;Darknite Drifter=classic;Jack Sheepe H&L .38=classic;Mahi Nipper .38=classic;Moneymaker W-10=classic;Mossy Mediator=classic;Neon Sunset Type 9=classic;Rogue Alpha DRX=classic;Sand Storm ES9=classic;Shack Attack W-14=classic;Spangled Vatra=classic;The Silver 1922=classic;Watcher Pro Moreland 850=classic'''.split(';'))
for l in src.splitlines():
    m=re.match(r'\s*(at|no\w*|un\w*|lost)\((0x[0-9a-f]{8}), "((?:[^"\\]|\\.)*)"(?:, (-?[\d.]+), (-?[\d.]+))?, (.+)\),\s*$',l)
    if not m: 
        if '0x' in l: print('??',l,file=sys.stderr)
        continue
    _,h,n,x,y,how=m.groups()
    k,a=re.match(r'(\w+)(?:\((.*)\))?$',how).groups()
    kind={'Shop':'shop','Found':'found','Hideout':'hideout','Mission':'mission','Story':'story','Event':'event','Range':'range','Lucia':'lucia','Edition':'edition'}[k]
    f=[h,f'"{n}"',x or 'false',y or 'false',f'"{kind}"']+([a.replace('_','')] if a else [])
    if kind=='shop': f.append('"'+SHOP.pop(n)+'"')
    how_text.append(f'    [{h}] = "{TEXT.pop(n)}",')
    rows.append('    { '+', '.join(f)+' },')
assert not SHOP and not TEXT,(SHOP,TEXT)
print(len(rows),sum('false, false' not in r for r in rows),file=sys.stderr)
t=open(sys.argv[2],encoding='utf-8').read().replace('--ROWS--','\n'.join(rows)).replace('--OBTAIN--','\n'.join(how_text))
open(sys.argv[3],'w',encoding='utf-8',newline='\n').write(t)
