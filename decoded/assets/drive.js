(function(){
'use strict';
const $=id=>document.getElementById(id), [nodes,roads,places,rules]=window.island;
const cv=$('roads'),ctx=cv.getContext('2d'),query=$('query');
const xy=(x,y)=>[(x+1.3)*70500,(50.69-y)*111200];
const pts=nodes.map(p=>xy(...p)),dist=(a,b)=>Math.hypot(a[0]-b[0],a[1]-b[1]);
const edges=pts.map(()=>[]),names=new Set(),normal=s=>s.toLowerCase().replace(/[^a-z0-9]/g,'');
const lines=roads.map(([name,type,one,path],i)=>{
 let minX=Infinity,minY=Infinity,maxX=-Infinity,maxY=-Infinity;
 path.forEach((v,k)=>{
  const [x,y]=pts[v];minX=Math.min(minX,x);maxX=Math.max(maxX,x);minY=Math.min(minY,y);maxY=Math.max(maxY,y);
  if(!k||!type)return;
  const u=path[k-1],len=dist(pts[u],pts[v]);
  edges[u].push([v,len,i]);if(!one)edges[v].push([u,len,i]);
 });
 const mid=path[path.length>>1];
 if(name&&!names.has(name)){places.push([name,...nodes[mid]]);names.add(name)}
 return {minX,maxX,minY,maxY,path,mid,type,name};
}).sort((a,b)=>a.type-b.type);
const index=places.map(p=>normal(p[0]));
function nearest(p){
 let best=500,id=-1;
 pts.forEach((x,i)=>{if(edges[i].length){let d=dist(x,p);if(d<best){best=d;id=i}}});
 return id;
}
const limits=new Map();
for(const [node,from,to,only] of rules){
 if(!limits.has(node))limits.set(node,[]);
 limits.get(node).push({from,to,only});
}
function plan(start,end){
 const a=nearest(start),b=nearest(end);
 if(a<0||b<0)return [];
 const cost=new Float64Array(pts.length).fill(Infinity),prev=[],q=[a],queued=new Set(q);
 cost[a]=0;
 for(let j=0;j<q.length;j++){
  const u=q[j];queued.delete(u);
  for(const [v,len,i] of edges[u]){
   if(prev[u] && limits.has(u) && limits.get(u).some(r=>
     r.from===prev[u][1] && (r.only ? r.to!==i : r.to===i && (r.from!==r.to||prev[u][0]===v))))continue;
   const t=cost[u]+len/[1,4,8,11,13,16][roads[i][1]];
   if(t>=cost[v]||t>=cost[b])continue;
   cost[v]=t;prev[v]=[u,i,len];
   if(!queued.has(v)){q.push(v);queued.add(v)}
  }
 }
 if(!isFinite(cost[b]))return [];
 let path=[],left=0;
 for(let v=b;v!==a;){
  const [u,i,len]=prev[v];
  path.push({u,v,i,left,len});left+=len;v=u;
 }
 return path.reverse();
}
let pos,stale=true,last,heading=0,center=xy(-1.29,50.7),scale=.017,follow=true,local=true;
let path=[],goal,external=[],cursor=0,spoken='',off=0,active=true;
let mode=+(localStorage.viewMode||0),sound=localStorage.sound!=='off';
const native=(key,value='')=>window.prompt(key,String(value))||'';
let [auto,delay]=native('settings').split(',');
function labels(){
 $('audio').textContent='Voice '+(sound?'on':'off');
 $('auto').textContent='Plexamp autoplay '+(auto==='true'?'on':'off');
 $('delay').textContent=delay==='8000'?'8s delay':'4s delay';
 $('mode').textContent=['2D ↑','3D ↑','2D N'][mode];
 window.course=mode===2?0:heading*180/Math.PI;
 window.tilt=mode===1?48:0;
}
$('audio').onclick=()=>{sound=!sound;localStorage.sound=sound?'on':'off';native('quiet');labels()};
$('auto').onclick=()=>{auto=String(auto!=='true');native('auto',auto);labels()};
$('delay').onclick=()=>{delay=delay==='8000'?'4000':'8000';native('delay',+delay/1000);labels()};
$('mode').onclick=()=>{mode=(mode+1)%3;localStorage.viewMode=mode;labels();draw();if(!local)onlineMap.locate()};
function draw(){
 if(!local)return;
 const w=innerWidth,h=innerHeight,r=Math.min(devicePixelRatio,2);
 if(cv.width!==Math.round(w*r)||cv.height!==Math.round(h*r)){cv.width=Math.round(w*r);cv.height=Math.round(h*r)}
 ctx.setTransform(r,0,0,r,0,0);
 const night=new Date().getHours()<7||new Date().getHours()>=19;
 ctx.fillStyle=night?'#192930':'#e2e9df';ctx.fillRect(0,0,w,h);
 const angle=mode===2?0:heading,c=Math.cos(angle),s=Math.sin(angle),cy=h*(mode===1?.55:.47);
 function screen(p){
  let x=(p[0]-center[0])*scale,y=(p[1]-center[1])*scale;
  const a=c*x+s*y,b=c*y-s*x,k=mode===1?1/Math.max(.18,1-b/(h*1.35)):1;
  return [w/2+a*k,cy+b*k*(mode===1?.72:1)];
 }
 const radius=Math.hypot(w,h)*(mode===1?3:1)/scale,labels=[],occupied=new Set();
 ctx.lineJoin=ctx.lineCap='round';
 for(const l of lines){
  if(l.maxX<center[0]-radius||l.minX>center[0]+radius||l.maxY<center[1]-radius||l.minY>center[1]+radius)continue;
  if(l.type&&scale<.08&&l.type<3)continue;
  ctx.beginPath();
  for(const v of l.path)ctx.lineTo(...screen(pts[v]));
  ctx.lineWidth=l.type?Math.max(.8,Math.min(10,scale*5)+l.type*.65):3;
  ctx.strokeStyle=!l.type?'#4098b7':l.type>=4?(night?'#9c916a':'#e0ad54'):(night?'#536570':'#fff');
  ctx.stroke();
  if(l.name && scale>.12 && l.type>1){
   const [x,y]=screen(pts[l.mid]),key=Math.round(x/125)+','+Math.round(y/36);
   if(x>25&&x<w-25&&y>20&&y<h-20&&!occupied.has(key)&&!occupied.has(l.name)){
    occupied.add(key);occupied.add(l.name);labels.push([l.name,x,y]);
   }
  }
 }
 if(path.length||external.length){
  ctx.beginPath();
  if(path.length){ctx.moveTo(...screen(pts[path[cursor].u]));for(let i=cursor;i<path.length;i++)ctx.lineTo(...screen(pts[path[i].v]))}
  else external.forEach(p=>ctx.lineTo(...screen(p)));
  ctx.lineWidth=7;ctx.strokeStyle='#178af4';ctx.stroke();
 }
 ctx.font='600 12px sans-serif';ctx.textAlign='center';ctx.lineWidth=3;
 ctx.strokeStyle=night?'#182630':'#fff';ctx.fillStyle=night?'white':'#1d3340';
 const shown=[];
 for(const t of labels.reverse()){
  const [name,x,y]=t,half=ctx.measureText(name).width/2+6;
  if(x-half<3||x+half>w-5||y<($('cue').hidden?76:117)||y>h-79||x+half>w-64)continue;
  if(pos&&Math.abs(screen(pos)[0]-x)<half+15&&Math.abs(screen(pos)[1]-y)<28)continue;
  if(shown.some(a=>Math.abs(a.x-x)<half+a.half&&Math.abs(a.y-y)<21))continue;
  shown.push({x,y,half});ctx.strokeText(...t);ctx.fillText(...t);
 }
 if(pos){
  ctx.save();ctx.translate(...screen(pos));ctx.rotate(heading-angle);ctx.fillStyle=stale?'#809298':'#0aaf99';ctx.strokeStyle='white';
  ctx.beginPath();ctx.moveTo(0,-16);ctx.lineTo(11,12);ctx.lineTo(0,7);ctx.lineTo(-11,12);ctx.closePath();ctx.stroke();ctx.fill();ctx.restore();
 }
}
function say(text,key){
 if(key!==spoken&&sound&&active&&!stale){native('voice',text);spoken=key}
}
function banner(text){$('cue').textContent=text;$('cue').hidden=!text}
function end(){goal=null;path=[];cursor=off=0;spoken='';$('stop').hidden=true;native('quiet');banner('');draw()}
$('stop').onclick=end;
function calculate(){
 path=plan(pos,goal);cursor=off=0;spoken='';
 if(!path.length){end();banner('No island route found or already nearby');return false}
 $('stop').hidden=false;return true;
}
function progress(){
 if(!path.length||stale)return;
 let best=Infinity,at=cursor;
 for(let i=cursor;i<Math.min(cursor+35,path.length);i++){
  const a=pts[path[i].u],b=pts[path[i].v],x=b[0]-a[0],y=b[1]-a[1];
  let f=Math.max(0,Math.min(1,((pos[0]-a[0])*x+(pos[1]-a[1])*y)/(x*x+y*y||1)));
  const d=dist(pos,[a[0]+f*x,a[1]+f*y]);
  if(d<=best){at=i;best=d}
 }
 if(best>65){banner('Checking route…');if(++off>=3)calculate();return}
 off=0;cursor=at;
 const remaining=path[at].left+dist(pos,pts[path[at].v]);
 if(remaining<35){end();banner('Near destination');say('Near destination','end');return}
 let text='Destination',meters=remaining,key='arrival';
 for(let i=at;i<path.length-1;i++){
  const a=path[i],b=path[i+1];
  if(a.i===b.i)continue;
  if(roads[b.i][4]||roads[a.i][4]){
   let exit=i+1;
   while(exit<path.length && roads[path[exit].i][4])exit++;
   const road=exit<path.length?roads[path[exit].i][0]:'';
   text=(roads[a.i][4]?'Exit roundabout':'Roundabout')+(road?' towards '+road:'');
   meters=remaining-a.left;key=String(i);break;
  }
  const p=pts[a.u],q=pts[a.v],r=pts[b.v];
  const delta=Math.atan2(r[1]-q[1],r[0]-q[0])-Math.atan2(q[1]-p[1],q[0]-p[0]);
  if(Math.cos(delta)>.84)continue;
  text=(Math.sin(delta)>0?'Right':'Left')+(roads[b.i][0]?' onto '+roads[b.i][0]:'');
  meters=remaining-a.left;key=String(i);break;
 }
 let range=meters>900?(meters/1609).toFixed(1)+' mi':Math.max(10,Math.round(meters/9.144)*10)+' yd';
 banner(range+' · '+text+'  |  '+(remaining/1609).toFixed(1)+' mi left');
 if(meters<280)say('In '+range.replace('yd','yards')+', '+text,key+(meters<55?'near':'far'));
 if(follow)scale=meters<170?1.15:.63;
}
function closeSheet(){$('sheet').hidden=true;query.blur();$('actions').hidden=false;$('cue').hidden=!$('cue').textContent}
$('close').onclick=closeSheet;
$('find').onclick=()=>{$('sheet').hidden=false;$('actions').hidden=true;$('cue').hidden=true;query.focus()};
$('go').onclick=()=>{
 if(!query.value.trim()){$('results').textContent='Enter a destination first';return}
 if(native('maps',query.value)==='ok'){end();closeSheet()}
 else $('results').textContent='Google Maps is unavailable';
};
query.oninput=()=>{
 const q=normal(query.value),results=$('results');results.textContent='';
 if(q.length<2)return;
 let ids=[],exact=[];
 index.forEach((s,i)=>{if(s===q)exact.push(i);else if(s.includes(q)&&ids.length<150)ids.push(i)});
 for(const i of exact.concat(ids.sort((a,b)=>index[a].length-index[b].length)).slice(0,8)){
  const [name,x,y]=places[i],btn=document.createElement('button');btn.textContent=name;
  btn.onclick=()=>{
   if(!pos||stale||!local){results.textContent='Live island GPS needed. Use Google Maps for mainland trips.';return}
   closeSheet();goal=xy(x,y);follow=true;center=pos;if(calculate())progress();draw();
  };
  results.appendChild(btn);
 }
 if(!results.children.length)results.textContent='No island match. Try a street name or Google Maps.';
};
$('cue').onclick=()=>{if(!goal)banner('')};
let gesture;
const span=e=>e.touches.length<2?0:Math.hypot(e.touches[1].clientX-e.touches[0].clientX,e.touches[1].clientY-e.touches[0].clientY);
cv.ontouchstart=e=>{gesture=[e.touches[0].clientX,e.touches[0].clientY,center,scale,span(e)]};
cv.ontouchend=()=>gesture=null;
cv.ontouchmove=e=>{
 if(!gesture)return;
 const [x,y,origin,z,l]=gesture;
 if(l&&span(e))scale=Math.max(.012,Math.min(4,z*span(e)/l));
 else{
  const a=mode===2?0:heading,dx=(x-e.touches[0].clientX)/z,dy=(y-e.touches[0].clientY)/z;
  follow=false;center=[origin[0]+dx*Math.cos(a)-dy*Math.sin(a),origin[1]+dx*Math.sin(a)+dy*Math.cos(a)];
 }
 draw();
};
window.avenueMap={
 update(lat,lon,old){
  const next=xy(lon,lat);
  if(!old&&(!last||dist(last,next)>9)){
   if(last&&dist(last,next)<300)heading=Math.atan2(next[0]-last[0],last[1]-next[1]);
   last=next;
  }
  labels();
  const islandNow=lat>50.56&&lat<50.785&&lon>-1.61&&lon<-1.045;
  if(!pos||islandNow!==local){scale=.65;follow=true;if(window.onlineMap)window.dispatchEvent(new Event('resize'))}
  pos=next;stale=old;local=islandNow;
  cv.hidden=$('credit').hidden=!local;$('map').hidden=local;
  if(!local){
   if(goal)end();
   if(!window.onlineMap){$('status').hidden=false;window.startOnline()}
   onlineMap.setVisible(active);onlineMap.update(lat,lon,old);return;
  }
  $('status').hidden=true;
  if(follow)center=pos;
  if(old&&goal)banner('Waiting for live GPS');
  progress();draw();
 },
 route(coords){external=(coords||[]).map(p=>xy(...p));if(window.onlineMap)onlineMap.route(coords||[]);draw()},
 zoom(n){if(!local)return onlineMap.zoom(n);scale=Math.max(.012,Math.min(4,scale*Math.pow(1.6,n)));draw()},
 locate(){if(!local)return onlineMap.locate();follow=true;if(pos){center=pos;scale=.8}draw()},
 clear(){pos=last=null;stale=true;end();if(window.onlineMap)onlineMap.clear()},
 setVisible(v){active=v;if(window.onlineMap)onlineMap.setVisible(v&&!local);if(v)draw();else native('quiet')},
 networkAvailable(){if(!local)onlineMap.networkAvailable()}
};
$('status').hidden=$('map').hidden=true;
window.addEventListener('resize',draw);labels();draw();
})();
