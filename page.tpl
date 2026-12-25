<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8">
<title>VA disability calculator</title>
<meta name="claude:search" content="A calculator for US Veterans Affairs combined disability ratings with the bilateral factor. A person adds each rated condition by tapping a body figure or a list, and sees the combined rating, monthly pay with dependents, and each step of the math. Teal band with a white body outline, orange for bilateral limbs. Also known as VA math or a combined ratings calculator.">
<meta name="viewport" content="width=device-width,initial-scale=1">
<link href="https://fonts.googleapis.com/css2?family=Public+Sans:wght@400;600;800&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light dark;--bg:light-dark(#fff,#0c1c1e);--ink:light-dark(#10272a,#e8f1f0);--soft:light-dark(#4b6063,#a5b9ba);--line:light-dark(#c9d6d6,#2f4649);--field:light-dark(#fff,#13292c);--band:light-dark(#0b5560,#083b43);--pale:light-dark(#e4efee,#12292c);--teal:light-dark(#0b5560,#6fc3cb);--hot:#ff8a5c;--hotink:light-dark(#b23c0c,#ff9d76)}
:root[data-theme=light]{color-scheme:light}:root[data-theme=dark]{color-scheme:dark}
*{box-sizing:border-box;min-width:0}
body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.55 "Public Sans",system-ui,sans-serif;overflow-x:clip}
.band{padding:clamp(24px,4vw,48px) max(16px,calc((100vw - 1160px)/2))}
h1{font-size:clamp(28px,4.4vw,40px);line-height:1.05;font-weight:800;margin:0 0 8px;text-wrap:balance}
h2{font-size:24px;line-height:1.15;font-weight:800;margin:0 0 14px}
p{margin:0 0 12px;max-width:66ch}
a{color:var(--teal)}
.top{background:var(--band);color:#fff}
.top a{color:#fff}
.two{display:grid;grid-template-columns:minmax(0,1.15fr) minmax(0,1fr);gap:clamp(20px,4vw,56px)}
.top .two{align-items:center}
#big{font-size:clamp(88px,15vw,150px);line-height:.95;font-weight:800;letter-spacing:-.04em;margin:18px 0 4px;font-variant-numeric:tabular-nums}
#pay{font-size:24px;font-weight:600;margin:0}
.top p{color:#dcebeb}
#say{margin-top:14px}
#say b{color:#fff}
figure{margin:0;text-align:center}
svg{width:100%;max-width:330px;height:auto;display:block;margin:auto}
figcaption{font-size:14px;color:#dcebeb}
.limb{cursor:pointer;outline:none}
.limb .s{stroke:#d9e9e8;fill:#d9e9e8;transition:stroke .15s,fill .15s}
.limb.on .s{stroke:#fff;fill:#fff}
.limb.off .s{stroke:#5e9299;fill:#5e9299}
.limb.bi .s{stroke:var(--hot);fill:var(--hot)}
.limb:hover .s{opacity:.85}
.limb:focus-visible .t{text-decoration:underline}
.limb:focus-visible .s{filter:drop-shadow(0 0 3px #fff)}
.limb text{font:800 15px "Public Sans",system-ui,sans-serif;fill:#0c3940;text-anchor:middle;pointer-events:none}
.limb .t{font-weight:600;font-size:14px;fill:#fff}
button,input,select{font:inherit;color:var(--ink)}
input,select{height:44px;width:100%;border:1px solid var(--line);border-radius:6px;background:var(--field);padding:0 10px}
button{min-height:44px;padding:0 16px;border-radius:6px;border:1px solid var(--teal);background:none;color:var(--teal);font-weight:600;cursor:pointer}
button.main{background:var(--band);border-color:var(--band);color:#fff}
button:disabled{opacity:.4;cursor:default}
:focus-visible{outline:3px solid var(--hot);outline-offset:2px}
.acts{display:flex;flex-wrap:wrap;gap:8px;margin:14px 0 20px}
.row{display:grid;grid-template-columns:minmax(0,1.5fr) minmax(0,1.2fr) 88px 44px;gap:8px;padding:8px 0;border-bottom:1px solid var(--line)}
.row button{padding:0;font-size:22px;line-height:1;border-color:transparent}
.row small{grid-column:1/-1;color:var(--hotink);font-size:14px;font-weight:600}
.row small:empty{display:none}
label{display:block;font-weight:600;font-size:15px}
label input,label select{margin-top:4px;font-weight:400}
.dep{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:14px;align-items:end}
.chk{display:flex;align-items:center;gap:10px;min-height:44px}
.chk input{width:22px;height:22px;margin:0;flex:none;accent-color:#0b7a87}
.note{color:var(--soft);font-size:15px}
.pale{background:var(--pale)}
#steps{list-style:none;margin:0;padding:0}
#steps li{padding:12px 0;border-top:1px solid var(--line)}
#steps .h{display:flex;flex-wrap:wrap;justify-content:space-between;gap:2px 16px}
#steps .h b:last-child{font-variant-numeric:tabular-nums}
.bar{display:flex;height:18px;margin-top:8px;background:var(--field);border-radius:3px;overflow:hidden}
.bar i{background:var(--teal);opacity:.45}.bar i+i{opacity:1}
.bi .bar i+i{background:var(--hot)}
.end{font-size:20px;margin:14px 0 0}
.sr{position:absolute;width:1px;height:1px;overflow:hidden;clip-path:inset(50%)}
@media(max-width:640px){.two{grid-template-columns:minmax(0,1fr)}svg{max-width:270px}.row{grid-template-columns:minmax(0,1fr) 88px 44px}.row .n{grid-column:1/-1}}
@media(prefers-reduced-motion:reduce){*{transition:none!important}}
</style></head><body>
<header class="band top"><div class="two">
<div>
<h1>VA disability calculator</h1>
<p>Tap the body to add a condition, then set its rating below.</p>
<div id="big">0%</div>
<p id="pay"></p>
<p id="say"></p>
<div class="sr" aria-live="polite" id="live"></div>
</div>
<figure>
<svg viewBox="0 0 320 400" id="fig" role="group" aria-label="Body figure, seen from behind"></svg>
<figcaption>Seen from behind, so your left is on the left. Orange limbs get the bilateral factor.</figcaption>
</figure>
</div></header>
<main>
<section class="band"><div class="two">
<div>
<h2>Your rated conditions</h2>
<div id="list"></div>
<div class="acts"><button class="main" id="add">Add a condition</button><button id="undo">Undo</button><button id="clear">Clear all</button></div>
<p class="note" id="sample"></p>
<p class="note">Load an example: <button id="ex1">Regulation example</button> <button id="ex2">Bilateral exception</button></p>
<p class="note">Hips, knees, ankles and feet count as the leg. Shoulders, elbows, wrists and hands count as the arm. Use "paired muscle" only when the same muscle is rated on both sides.</p>
</div>
<div>
<h2>Your dependents</h2>
<div class="dep">
<label class="chk"><input type="checkbox" id="spouse">Spouse</label>
<label class="chk"><input type="checkbox" id="aid">Spouse needs Aid and Attendance</label>
<label>Children under 18<input type="number" inputmode="numeric" min="0" max="20" id="kids" value="0"></label>
<label>Children 18 to 23 in school<input type="number" inputmode="numeric" min="0" max="20" id="school" value="0"></label>
<label>Dependent parents<select id="parents"><option>0</option><option>1</option><option>2</option></select></label>
</div>
<p class="note" style="margin-top:14px">Dependents raise the payment only at 30% and above. Pay uses <a href="https://www.va.gov/disability/compensation-rates/veteran-rates/">VA's rates effective December 1, 2026</a>.</p>
</div>
</div></section>
<section class="band pale"><h2>How the math works out</h2>
<p>Each rating takes its share of what is left, not of the whole 100%. That is why the ratings don't simply add up.</p>
<ol id="steps"></ol><p class="end" id="end"></p>
</section>
<section class="band">
<h2>What this does not cover</h2>
<p>This is an estimate, not a VA decision. It leaves out special monthly compensation, individual unemployability (TDIU), the limit on ratings for one limb (the amputation rule), and any offsets to your payment.</p>
<p>The math follows <a href="https://www.law.cornell.edu/cfr/text/38/4.25">38 CFR 4.25</a> for combined ratings and <a href="https://www.law.cornell.edu/cfr/text/38/4.26">38 CFR 4.26</a> for the bilateral factor. What you enter stays in this page. It is not saved or sent anywhere, so it clears when you close the page.</p>
</section>
</main>
<script id="engine">
// Same rules as va_math.py. test_va_math.py checks that both give the same answers.
const RATES=/*RATES*/;
const PAIRS={left_arm:'right_arm',right_arm:'left_arm',left_leg:'right_leg',right_leg:'left_leg',left_muscle:'right_muscle',right_muscle:'left_muscle'};
const combine=(a,b)=>Math.floor((100*a+(100-a)*b+50)/100);
const combineAll=list=>[...list].sort((a,b)=>b-a).reduce(combine,0);
const addFactor=v=>Math.min(100,Math.floor((11*v+5)/10));
const roundToTen=v=>Math.min(100,Math.floor((v+5)/10)*10);
function splitBilateral(cs){
  const places=new Set(cs.map(c=>c.place)),paired=c=>places.has(PAIRS[c.place]);
  return [cs.filter(paired),cs.filter(c=>!paired(c))];
}
function score(bi,others){
  const list=others.map(c=>c.rating);
  if(bi.length)list.push(addFactor(combineAll(bi.map(c=>c.rating))));
  return combineAll(list);
}
function calculate(conditions){
  const active=conditions.filter(c=>c.rating>0),[bilateral,others]=splitBilateral(active);
  const combined=score(bilateral,others),standard=roundToTen(combined);
  let best={combined,rating:standard,bilateral,removed:[],others,standard};
  if(!bilateral.length||standard===100)return best;
  // 38 CFR 4.26(d): try leaving limbs out of the factor and keep the best rating.
  const kinds={};
  for(const c of bilateral)(kinds[c.place+c.rating]??=[]).push(c);
  const groups=Object.values(kinds);
  const walk=(i,kept,removed)=>{
    if(i<groups.length){
      for(let k=0;k<=groups[i].length;k++)walk(i+1,[...kept,...groups[i].slice(0,k)],[...removed,...groups[i].slice(k)]);
      return;
    }
    if(splitBilateral(kept)[1].length)return;
    const v=score(kept,[...others,...removed]),r=roundToTen(v);
    if((r-best.rating||best.removed.length-removed.length||v-best.combined)>0)best={...best,combined:v,rating:r,bilateral:kept,removed};
  };
  walk(0,[],[]);
  return best;
}
function monthlyPay(rating,{spouse,parents,children,school_children,spouse_aid}){
  if(rating<10)return 0;
  if(rating<30)return RATES.flat[rating];
  const col=RATES.columns.indexOf(rating),key=[children+school_children&&'child',spouse&&'spouse',parents&&parents+'parent'].filter(Boolean).join('+')||'alone';
  if(children)children--;else if(school_children)school_children--;
  const pay=RATES.base[key][col]+children*RATES.extra_child_under_18[col]+school_children*RATES.extra_child_in_school[col]+(spouse&&spouse_aid?RATES.spouse_aid_attendance[col]:0);
  return Math.round(pay*100)/100;
}
</script>
<script>{
const $=i=>document.getElementById(i),esc=s=>String(s).replace(/[&<>"']/g,c=>'&#'+c.charCodeAt()+';');
const NAMES={body:'Rest of body',left_arm:'Left arm',right_arm:'Right arm',left_leg:'Left leg',right_leg:'Right leg',left_muscle:'Paired muscle, left',right_muscle:'Paired muscle, right'};
const EX={
 ex1:{say:'Showing the worked example from 38 CFR 4.26. Clear it to enter your own.',list:[['Condition A','body',60],['Condition B','body',20],['Left knee','left_leg',10],['Right knee','right_leg',10]]},
 ex2:{say:'Showing a made-up case where the bilateral factor would lower the rating, so VA must leave it out.',list:[['Condition A','body',70],['Condition B','body',50],['Condition C','body',50],['Left knee','left_leg',10],['Right knee','right_leg',10]]}};
let list=[],say='',past=[];
const DEP=['spouse','aid','kids','school','parents'];
const load=k=>{list=EX[k].list.map(([name,place,rating])=>({name,place,rating}));say=EX[k].say};
const copy=()=>({list:list.map(c=>({...c})),say});
const keep=()=>{past.push(copy());if(past.length>50)past.shift()};
const LIMBS=[
 ['body','<circle class="s" cx="160" cy="42" r="29"/><path class="s" d="M118 92Q160 78 202 92L196 160Q192 190 200 218Q160 232 120 218Q128 190 124 160Z"/>',160,160,160,102,'Body'],
 ['left_arm','<path class="s" d="M101 104Q82 150 76 222" fill="none" style="fill:none" stroke-width="29" stroke-linecap="round"/>',85,166,44,120,'Left arm'],
 ['right_arm','<path class="s" d="M219 104Q238 150 244 222" fill="none" style="fill:none" stroke-width="29" stroke-linecap="round"/>',235,166,280,120,'Right arm'],
 ['left_leg','<path class="s" d="M137 245Q134 310 131 374" style="fill:none" stroke-width="35" stroke-linecap="round"/>',134,312,82,318,'Left leg'],
 ['right_leg','<path class="s" d="M183 245Q186 310 189 374" style="fill:none" stroke-width="35" stroke-linecap="round"/>',186,312,240,318,'Right leg']];
$('fig').innerHTML=LIMBS.map(([p,d,x,y,tx,ty,t])=>`<g class="limb" id="fig-${p}" role="button" tabindex="0" aria-label="Add a condition: ${NAMES[p]}">${d}<text x="${x}" y="${y}"></text>${p=='body'?'':`<text class="t" x="${tx}" y="${ty}">${t}</text>`}</g>`).join('');
const deps=()=>{const n=i=>Math.min(20,Math.max(0,Math.floor(+$(i).value)||0));return {spouse:$('spouse').checked,spouse_aid:$('aid').checked,children:n('kids'),school_children:n('school'),parents:+$('parents').value}};
const money=v=>v.toLocaleString('en-US',{style:'currency',currency:'USD'});
function rows(){
  $('list').innerHTML=list.map((c,i)=>`<div class="row" data-i="${i}"><input class="n" id="n${i}" aria-label="Condition name" placeholder="Name (optional)" maxlength="60" value="${esc(c.name)}"><select id="p${i}" aria-label="Location">${Object.entries(NAMES).map(([k,v])=>`<option value="${k}"${k==c.place?' selected':''}>${v}</option>`).join('')}</select><select id="r${i}" aria-label="Rating">${[0,10,20,30,40,50,60,70,80,90,100].map(v=>`<option value="${v}"${v==c.rating?' selected':''}>${v}%</option>`).join('')}</select><button data-x="${i}" aria-label="Remove ${esc(c.name||NAMES[c.place])}">×</button><small></small></div>`).join('')||'<p>No conditions yet. Tap the body above or add one here.</p>';
}
function show(){
  const r=calculate(list),pay=monthlyPay(r.rating,deps());
  $('big').textContent=r.rating+'%';
  $('pay').textContent=money(pay)+' a month';
  $('live').textContent=`Combined rating ${r.rating} percent, ${money(pay)} a month`;
  let next='';
  if(list.length&&r.rating<100)for(let x=10;x<=100;x+=10){
    const n=calculate([...list,{place:'body',rating:x}]).rating;
    if(n>r.rating){next=` Another ${x}% condition on the rest of the body would make it ${n}%.`;break}
  }
  $('say').innerHTML=list.length?`The exact combined value is <b>${r.combined}</b>, which rounds to ${r.rating}%.${next}`:'Your rating will appear here.';
  for(const [p] of LIMBS){
    const g=$('fig-'+p),mine=list.filter(c=>c.place==p||p=='body'&&/muscle/.test(c.place)),v=combineAll(mine.map(c=>c.rating));
    g.setAttribute('class','limb '+(p!='body'&&r.bilateral.some(c=>c.place==p)?'bi':mine.length?'on':'off'));
    g.querySelector('text').textContent=mine.length?v+'%':'+';
  }
  document.querySelectorAll('.row').forEach((e,i)=>{const c=list[i];e.querySelector('small').textContent=r.bilateral.includes(c)?'In the bilateral factor':r.removed.includes(c)?'Left out of the bilateral factor, because that gives a higher rating':''});
  const label=c=>esc(c.name||NAMES[c.place]),items=[...r.others,...r.removed].map(c=>({t:label(c),v:c.rating}));
  let h='';
  if(r.bilateral.length){
    const g=combineAll(r.bilateral.map(c=>c.rating)),f=addFactor(g);
    h=`<li class="bi"><div class="h"><b>Bilateral group: ${r.bilateral.map(c=>`${label(c)} ${c.rating}%`).join(', ')}</b><b>${g} + ${(g/10).toFixed(1)} = ${f}</b></div><div>These combine to ${g}. The bilateral factor adds 10% of that, and the result is ${g*1.1>100?'capped at 100':'rounded to '+f}. From here the group counts as one ${f}% rating.</div></li>`;
    items.push({t:'Bilateral group',v:f,bi:1});
  }
  items.sort((a,b)=>b.v-a.v);
  let t=0;
  for(const s of items){
    const n=combine(t,s.v);
    h+=`<li${s.bi?' class="bi"':''}><div class="h"><b>${s.t}, ${s.v}%</b><b>${t?`${t} and ${s.v} combine to ${n}`:`Start at ${n}`}</b></div><div class="bar" aria-hidden="true"><i style="width:${t}%"></i><i style="width:${n-t}%"></i></div></li>`;
    t=n;
  }
  $('steps').innerHTML=h;
  $('end').innerHTML=!items.length?'Add a rated condition to see the steps.':`<b>${r.combined} rounds to ${r.rating}%.</b> VA rounds to the nearest 10 once, at the end.`+(r.removed.length?` With every paired limb in the bilateral factor this would have been ${r.standard}%. Under 38 CFR 4.26(d), VA leaves limbs out when that gives you the higher rating.`:'');
  $('sample').textContent=say;$('undo').disabled=!past.length;$('clear').disabled=!list.length;
}
const all=()=>{rows();show()};
const change=f=>{keep();f();all()};
const add=place=>{if(list.length<30)change(()=>{list.push({name:'',place,rating:10})})};
for(const [p] of LIMBS){$('fig-'+p).onclick=()=>add(p);$('fig-'+p).onkeydown=e=>{if(e.key=='Enter'||e.key==' '){e.preventDefault();add(p)}}}
$('add').onclick=()=>{add('body');$('n'+(list.length-1)).focus()};
$('undo').onclick=()=>{const p=past.pop();if(p){({list,say}=p);all()}};
$('clear').onclick=()=>change(()=>{list=[];say=''});
$('ex1').onclick=()=>change(()=>load('ex1'));$('ex2').onclick=()=>change(()=>load('ex2'));
$('list').onclick=e=>{const x=e.target.dataset.x;if(x!=null){change(()=>list.splice(+x,1));$('add').focus()}};
$('list').addEventListener('change',e=>{
  const c=list[+e.target.closest('.row').dataset.i],k={n:'name',p:'place',r:'rating'}[e.target.id[0]];
  keep();c[k]=k=='rating'?+e.target.value:e.target.value;show();
});
for(const i of DEP)$(i).addEventListener('input',show);
const hot=window.claude?.hot,el=i=>$(i).type=='checkbox'?'checked':'value';
hot?.snapshot(()=>({list,say,past,dep:DEP.map(i=>$(i)[el(i)])}));
const start=d=>{if(d?.list){({list,say}=d);past=d.past||[];d.dep?.forEach((v,n)=>$(DEP[n])[el(DEP[n])]=v)}else load('ex1');all()};
hot?.ready?hot.ready(start):start(hot?.data??{});
}</script></body></html>
