const fs=require('node:fs');
const assert=require('node:assert/strict');
const inputWidths=[1,1];
const outputWidths=[3,3,1,2,2];
const inputs=["reset","side_request"];
const outputs=["phase","clocks_left","pending","north_south","east_west"];
function decode(word,widths) {
 let packed=BigInt('0x'+word);
 return widths.map((_,i)=>{
  const rest=widths.slice(i+1).reduce((sum,w)=>sum+w,0);
  return Number((packed>>BigInt(rest)) & ((1n<<BigInt(widths[i]))-1n));
 });
}
const fixture=fs.readFileSync('vectors.hex','utf8').trim().split(/\s+/);
const [header,...rows]=fs.readFileSync('trace.tsv','utf8').trim().split(/\r?\n/);
assert.equal(header,'cycle\tinputs\toutputs');
assert.equal(rows.length,fixture.length);
const outputWidth=BigInt(outputWidths.reduce((sum,w)=>sum+w,0));
const samples=rows.map((line,i)=>{
 const [cycle,input,output]=line.split('\t');
 assert.equal(Number(cycle),i);
 assert.match(input,/^[0-9a-f]+$/i);
 assert.match(output,/^[0-9a-f]+$/i);
 assert.equal((BigInt('0x'+input)<<outputWidth)|BigInt('0x'+output),BigInt('0x'+fixture[i]),'RTL vector '+i);
 return [i,...decode(input,inputWidths),...decode(output,outputWidths)];
});
const html=fs.readFileSync('lab.html','utf8');
const marker='/* RTL_CAPTURE */ null';
assert.equal(html.split(marker).length,2);
fs.mkdirSync('dist',{recursive:true});
fs.writeFileSync('dist/index.html',html.replace(marker,()=>JSON.stringify({inputs,outputs,samples})));
console.log('Validated '+samples.length+' recorded RTL cycles.');
