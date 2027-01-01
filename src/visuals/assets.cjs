const fs=require("fs"),z=require("zlib"),dir="mods/TWzzz3D_BathWater/common/media/",out=dir+"viewpoint/addons/twzzz.visuals/",save=(f,s)=>fs.writeFileSync(out+f,s)
let seed=45,rand=()=>((seed=seed*16807%2147483647)/2147483647-.5)
function num(i){let b=Buffer.alloc(4);b.writeUInt32BE(i>>>0);return b}
function chunk(k,b){let d=Buffer.concat([Buffer.from(k),b]);return Buffer.concat([num(b.length),d,num(z.crc32(d))])}
function texture(name,size,pixel){
let b=Buffer.alloc(size*(size*4+1)),p=0
for(let y=0;y<size;y++){p++;for(let x=0;x<size;x++) for(let c of pixel(x,y))b[p++]=Math.min(255,Math.max(0,c))}
save(name+".png",Buffer.concat([Buffer.from("89504e470d0a1a0a","hex"),chunk("IHDR",Buffer.concat([num(size),num(size),Buffer.from([8,6,0,0,0])])),chunk("IDAT",z.deflateSync(b)),chunk("IEND",Buffer.alloc(0))]))
save(name+".mtl","newmtl water\nKd 1 1 1\nd 1\nmap_Kd "+name+".png\n")
}
let props=[]
;[[169,144,216],[242,185,92],[236,166,193],[88,164,131],[169,199,101],[215,95,127]].forEach((rgb,i)=>{
let k="salt"+i
texture(k,128,(x,y)=>{let a=Math.sin(x*Math.PI/64),b=Math.sin(y*Math.PI/64),n=rand()*6+4*Math.sin(11*b+2*a)+3*Math.cos(8*a+3*b)+10*Math.pow(Math.cos(14*b+4*a),16);return [...rgb.map(c=>c+n),186+n/3]})
for(let j=0;j<16;j++){
let id=k+"part"+j
save(id+".obj",fs.readFileSync(dir+"tw-bath/twbath-clear"+Math.floor(j/4)+j%4+".obj","utf8").replace("clear.mtl",k+".mtl"))
props.push("model."+id+"="+id+".obj")
}})
let obj=["mtllib straw.mtl","usemtl water"],count=0
const palette=[[103,65,36],[219,170,76],[162,58,39],[46,64,86],[40,27,21],[178,118,55],[241,206,145],[109,30,24]]
texture("straw",128,(x,y)=>{let i=x>>4,n=rand()*17+(i==2&&((x%8<2)||(y%13<3))?-42:0)+(i==1?13*Math.sin(x*7):0);return [...palette[i].map(c=>c+n),255]})
function box(x,y,z,w,d,h,c){
let vs=[];for(let i=0;i<8;i++)vs.push([x+(i&1?w:-w)/2,y+(i&2?d:-d)/2,z+(i&4?h:-h)/2])
for(let face of [[0,2,3,1],[4,5,7,6],[0,1,5,4],[1,3,7,5],[3,2,6,7],[2,0,4,6]]){
face.forEach((v,i)=>{obj.push("v "+vs[v].map(x=>x.toFixed(4)).join(" "),"vt "+((c+([1,2].includes(i)?.88:.12))/8)+" "+(i>1?.96:.04))})
for(let f of [[1,2,3],[1,3,4]])obj.push("f "+f.map(i=>(i+count)+"/"+(i+count)).join(" "))
count+=4}}
box(0,0,.86,.08,.09,1.72,0);box(0,0,1.36,1.58,.075,.075,0)
box(0,0,1.13,.47,.27,.59,2);box(0,0,.88,.49,.29,.07,0)
for(let s of [-1,1]){
box(s*.43,0,1.35,.43,.19,.2,2);box(s*.68,0,1.35,.14,.17,.15,1)
box(s*.13,0,.62,.21,.22,.45,3)
for(let i=0;i<7;i++){box(s*.13+rand()*.18,rand()*.16,.38,.021,.027,.16+rand()*.12,1);box(s*.77,rand()*.15,1.35+rand()*.14,.19+rand()*.16,.02,.023,1)}
}
box(0,0,1.61,.31,.27,.3,6)
for(let s of [-1,1]){for(let x of [-.07,.07])box(x,s*.14,1.64,.036,.02,.043,4);box(0,s*.14,1.55,.129,.02,.019,4)}
box(0,0,1.47,.34,.31,.075,7);box(0,0,1.77,.59,.51,.044,1);box(0,0,1.855,.34,.32,.15,5);box(0,0,1.815,.35,.33,.044,0)
save("scarecrow.obj",obj.join("\n")+"\n");props.push("model.twscarecrow=scarecrow.obj");save("models.properties",props.join("\n")+"\n")
