# vmdia
hello guys!

this is my first bash project. as it is written in the description, this is a bundle of bash scripts for diagnostics of your vm's. at first i created this because i needed to test network isolation in all of my vm's in the lab regularly and fast. when other routine tasks will arise, i'll create more scripts and add them to project.
in the end, i hope to develop this to a full-fledged instrument, but now it will be just a bundle.

# scripts list:
## vmdia_web_interfaces
should be executed on host, lists all vm's and their network adapters, so you can easily see if, for example, you forgot to disconnect the second adapter from NAT

### installation:
```bash
git clone https://github.com/m0thyyyy/vmdia
cd vmdia
chmod +x vmdia_web_interfaces.sh
```
### usage:
```bash
./vmdia_web_interfaces.sh
```

## vmdia_net_isolation
executed on vm's, testing isolation from internet. shows if your machine is connected to internet, also checks if there is MAC collision. you can also specify a log file - a command output will be written there. with <-o> argument you can see command output right in terminal.

### installation:
```bash
git clone https://github.com/m0thyyyy/vmdia
cd vmdia
chmod +x vmdia_net_isolation.sh
```
### usage:
```bash
./vmdia_net_isolation.sh [log_file] [-o]
```

# conclusion
for now, that's all.
you can use it any way you want, i would be happy if my work is useful for someone else. and if you're a content creator, then please include a link to my profile, if you don't mind.
enjoy!
