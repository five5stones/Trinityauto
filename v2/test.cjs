const {chromium}=require('playwright'),assert=require('node:assert');
(async()=>{
 const browser=await chromium.launch({executablePath:'/usr/bin/chromium',args:['--no-sandbox']});
 try{
 const p=await browser.newPage({viewport:{width:520,height:340}});
 const errors=[];p.on('pageerror',e=>errors.push(String(e)));
 p.on('dialog',d=>d.accept(d.message()==='settings'?'false,4000':''));
 await p.goto('http://127.0.0.1:8123/map.html');
 console.log(errors);
 await p.evaluate(()=>avenueMap.update(50.6994,-1.294,false));
 await p.click('#mode');await p.click('#find');await p.fill('#query','PO33 2');
 console.log(await p.locator('#results').innerText());
 await p.locator('#results button').first().click({timeout:2000});
 const cue=()=>p.locator('#cue').textContent();
 console.log(await cue());assert((await cue()).includes('left'));
 for(let i=0;i<4;i++)await p.evaluate(i=>avenueMap.update(50.632+i*.0002,-1.175,false),i);
 console.log(await cue());assert((await cue()).includes('left'));
 await p.screenshot({path:'/tmp/road.png'});
 await p.click('#stop');await p.reload();assert.equal(await p.locator('#mode').textContent(),'3D ↑');
 assert.deepEqual(errors,[]);
 }finally{await browser.close()}
})()
