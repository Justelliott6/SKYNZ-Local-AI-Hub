const assert=require('assert'),fs=require('fs')
class E{setAttribute(){}constructor(){this.dataset={};this.children=[];this.value=''}append(...a){this.children.push(...a)}add(e){this.append(e)}replaceChildren(...a){this.children=a}}
const els={},document={getElementById:id=>els[id]??=new E,createElement:()=>new E,querySelectorAll:()=>[]},Option=class{constructor(t,v){this.value=v}},confirm=()=>true
let up=false,models=[]
async function fetch(path,opts){
 if(path=='/api/tags'&&!up)return new Response('',{status:503})
 if(path=='/api/pull'){models.push({name:JSON.parse(opts.body).model});return new Response('{"status":"loading","total":2,"completed":1}\n{"status":"success"}')}
 return Response.json({models,ram:8,response:'Hi',total_duration:1e9})
}
const wait=()=>new Promise(r=>setTimeout(r,100))
eval(fs.readFileSync('Hub/index.html','utf8').split('<script>')[1].split('</script>')[0]+`
;(async()=>{
 while(busy)await wait()
 console.log(els.log);assert.equal($('offline').hidden,false);up=true;$('refresh').onclick();await wait()
 assert(online);$('catalog').children[1].children[2].onclick();await wait()
 assert.equal($('pick').value,'qwen2.5:3b');$('prompt').value='hello';$('run').onclick();await wait()
 assert.equal($('answer').textContent,'Hi');$('unload').onclick();await wait()
 assert($('log').textContent.includes('unload requested'));download('bad:cloud');assert($('log').textContent.includes('Enter a local'))
 console.log('PASS offline reconnect download select prompt unload reject cloud')
})()`)
