import osmium,json,sys
points=[]; ids={}; roads=[]; places=set(); banned=set(); ways={}; rules=[]
def place(t,x,y):
    if t.get('addr:postcode') or t.get('addr:street') or (t.get('name') and any(k in t for k in ('place','amenity','tourism','shop','railway'))):
        title=' '.join(t.get(k,'') for k in ('name','addr:housenumber','addr:street','addr:city','addr:postcode'))
        if title.strip():places.add((' '.join(title.split()),round(x,5),round(y,5)))
class Extract(osmium.SimpleHandler):
 def node(self,n):
    if n.tags.get('barrier') in ['bollard','bus_trap','block','cycle_barrier','gate'] and n.tags.get('motor_vehicle',n.tags.get('access'))!='yes': banned.add(n.id)
    place(n.tags,n.location.lon,n.location.lat)
 def way(self,w):
    if len(w.nodes)<2:return
    t=w.tags; h=t.get('highway','').split('_')[0]
    if t.get('addr:street') or t.get('addr:postcode') or t.get('name'):
        place(t,w.nodes[0].lon,w.nodes[0].lat)
    coast=t.get('natural')=='coastline'
    if not coast and (h not in 'primary secondary tertiary residential unclassified service living trunk'.split() or t.get('area')=='yes' or t.get('motorcar',t.get('motor_vehicle',t.get('vehicle',t.get('access','yes')))) not in ['yes','permissive','designated','destination'] or t.get('service') in ('driveway','parking_aisle')):return
    path=[]
    for n in w.nodes:
        key=(n.ref,w.id,len(path)) if n.ref in banned or coast else n.ref
        if key not in ids:
            ids[key]=len(points)
            points.append([round(n.lon,6),round(n.lat,6)])
        path.append(ids[key])
    one=t.get('oneway','yes' if t.get('junction')=='roundabout' else 'no')
    if one=='-1':path.reverse()
    if any(n.ref in banned for n in list(w.nodes)[1:-1]):return
    ways[w.id]=len(roads)
    roads.append([t.get('name',t.get('ref','')),0 if coast else dict(primary=5,trunk=5,secondary=4,tertiary=3,service=1).get(h,2),int(one in ('yes','true','1','-1')),path,int(t.get('junction')=='roundabout')])
 def relation(self,r):
    rule=r.tags.get('restriction','')
    if not rule.startswith(('only_','no_')):return
    m={x.role:x for x in r.members}
    if not all(k in m for k in ('from','via','to')) or m['via'].type!='n':return
    if m['via'].ref in ids and m['from'].ref in ways and m['to'].ref in ways:
        rules.append([ids[m['via'].ref],ways[m['from'].ref],ways[m['to'].ref],rule.startswith('only_')])
Extract().apply_file(sys.argv[1],locations=True)
print(len(points),len(roads),len(places))
print(len(rules),'restrictions')
with open('decoded/assets/island.js','w') as f:
    f.write('window.island=')
    json.dump([points,roads,sorted(places),rules],f,separators=(',',':'))
