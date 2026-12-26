[ENABLE]
aobscanmodule(sr_notoriety_event_site,SaintsRow_DX12.exe,41 3B CE 73 ?? ?? ?? 01 ?? 8B ?? ?? 8B ?? E8)
assert(sr_notoriety_event_site,41 3B CE 73)
alloc(sr_notoriety_event_saved,0x1000,sr_notoriety_event_site)

sr_notoriety_event_saved:
  readmem(sr_notoriety_event_site,4)

sr_notoriety_event_site:
  db 41 3B CE EB

registersymbol(sr_notoriety_event_site)
registersymbol(sr_notoriety_event_saved)

[DISABLE]
sr_notoriety_event_site:
  readmem(sr_notoriety_event_saved,4)
unregistersymbol(sr_notoriety_event_saved)
unregistersymbol(sr_notoriety_event_site)
dealloc(sr_notoriety_event_saved)
