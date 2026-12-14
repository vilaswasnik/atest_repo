#USAGE=$[(df -h / --output=pcent | tail -1 | tr -d '%')]
USAGE = 72
if USAGE > 80:
    print("WARNING: disk usage is above 80%")
else: 
    print("Disk is ok")

