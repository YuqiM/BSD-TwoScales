// Execute the local inline script with a minimal stand-in for the controls.
// Tests arithmetic and state changes. No layout assertions.
const fs=require('node:fs'),vm=require('node:vm'),assert=require('node:assert/strict');
const html=fs.readFileSync(__dirname+'/Lab.html','utf8');
const fields={};
for(const [tag,id] of html.matchAll(/<[^>]*?\bid="(\w+)"[^>]*>/g))fields[id]={value:tag.match(/value="([^"]*)"/)?.[1],checked:tag.includes('checked')};
fields.prime.value='5';
for(let i=1;i<=4;i++)fields['b'+i]={checked:i===3};
const c=vm.createContext({document:{getElementById:id=>fields[id],addEventListener(){}}});
const run=code=>vm.runInContext(code,c);
run(html.split('<script>')[1].split('</script>')[0]);
assert.equal(run("Object.values(groups).map(g=>g.n).join()"),'7,10,18,30,82');
assert.equal(run("Object.values(groups).slice(1).map(g=>g.bits.join('')).join()"),'0110,0010,1010,0111');
fields.meet.onclick();assert.match(fields.ratio.textContent,/Ratio 10 /);
fields.none.checked=true;run('update()');assert.match(fields.ratio.textContent,/Ratio 16 /);
assert.match(fields.read.textContent,/Filtered value 1 /);
fields.best.onclick();assert(Math.abs(run("14*pow('trial')**6*15/(2*pow('error'))")-2)<1e-8);
fields.half.onclick();
for(let i=0;i<16;i++){
 for(let j=0;j<4;j++)fields['b'+(j+1)].checked=!!(i&2**j);
 run('update()');assert.equal(fields.test.textContent.includes('Impossible'),!!i);
}
for(let i=0;i<8;i++){
 ['points','external','coeff'].forEach((k,j)=>fields[k].checked=!!(i&2**j));
 run('update()');assert.equal(fields.conclusion.textContent.includes('Both ranks'),i===7);
}
console.log('Passed counts, parity rows, all 16 parities, all 8 premise sets, ratio, cancellation and noise optimum.');
