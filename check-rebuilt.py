import pathlib, subprocess, tempfile, struct
from pathlib import Path
symbols={}
for name in ['rmnet_shs','rmnet_perf','gspca_main']:
 with tempfile.TemporaryDirectory() as tmp:
  data=Path(tmp)/'versions'
  subprocess.run(['llvm-objcopy','--dump-section','__versions='+str(data),'test-kit/'+name+'.ko',tmp+'/copy'],check=True)
  blob=data.read_bytes()
  assert blob and len(blob)%64==0
  for crc,b in struct.iter_unpack('<Q56s',blob):
   key=b.split(b'\0')[0].decode()
   assert symbols.setdefault(key,crc)==crc
print(len(symbols),'vendor symbol versions read')
if not Path('out/Module.symvers').exists(): raise SystemExit('Build incomplete')
built={row.split()[1]:int(row.split()[0],16) for row in Path('out/Module.symvers').read_text().splitlines() if row.strip()}
bad=[k for k,v in symbols.items() if built.get(k)!=v]
if bad: raise SystemExit('STOP. Missing or incompatible symbols: '+', '.join(bad))
print('Symbol versions match. This does not prove bootability.')
