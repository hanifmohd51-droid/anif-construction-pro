export function schedule(tasks){
 const map=new Map(tasks.map(t=>[String(t.id),t])), out=new Map(), visiting=new Set(), edges=[];
 if(map.size!==tasks.length)throw Error('Duplicate task ID');
 function visit(id){if(out.has(id))return out.get(id);if(visiting.has(id))throw Error('Circular dependency: '+id);const t=map.get(id);if(!t)throw Error('Unknown predecessor '+id);visiting.add(id);const d=Number(t.duration);if(!Number.isInteger(d)||d<0||d>36500)throw Error('Invalid duration: '+id);let s=0;
 for(const token of (t.pred||'').split(',').map(x=>x.trim()).filter(Boolean)){const m=token.match(/^(\d+)(FS|SS|FF|SF)?([+-]\d+)?$/i);if(!m)throw Error('Invalid dependency: '+token);const p=visit(m[1]),type=(m[2]||'FS').toUpperCase(),lag=Number(m[3]||0);const w=({FS:p.d,SS:0,FF:p.d-d,SF:-d})[type]+lag;s=Math.max(s,p.s+w);edges.push({from:m[1],to:id,w});}
 const r={...t,s,d,f:s+d};out.set(id,r);visiting.delete(id);return r;}
 tasks.forEach(t=>visit(String(t.id)));const finish=Math.max(0,...Array.from(out.values(),t=>t.f));const order=[...out.keys()].reverse();for(const id of order){const r=out.get(id);r.latest=finish-r.d;for(const e of edges.filter(e=>e.from===id))r.latest=Math.min(r.latest,out.get(e.to).latest-e.w);r.float=r.latest-r.s;}
 return {rows:tasks.map(t=>out.get(String(t.id))),finish};
}
export function dateAt(start,days){const d=new Date(start+'T00:00:00Z');d.setUTCDate(d.getUTCDate()+days);return d.toISOString().slice(0,10)}
