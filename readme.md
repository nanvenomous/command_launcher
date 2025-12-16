I'd like to ask a question about an automation strategy which has eluded me.
### What I'm trying to do

I'd like to have a script which:
1. can launch a new terminal emulator
2. then run a login shell in the terminal emulator (with all my personal shell initialization)
3. can then run an arbitrary program or command of my choosing
4. then on completion or termination of the program the shell stays alive and interactive
5. also the arbitrary command is added to shell history

Hopefully I explained that well. 
Unfortunately something like `alacritty -e bash -c 'echo hello'` does not fulfill these requirements.
With the above the terminal is closed after program completion and is not run with shell initialization (login shell).

I'll share my solution, but I'm curious if there is an easier way to accomplish the same.

### Current Solution

I also put the code in [this repo](https://github.com/nanvenomous/command_launcher)

I add the following to the __end__ my `~/.bashrc`
```bash
if [[ -n ${INIT_CMD} ]]; then
    print -s "${INIT_CMD}"
    eval "${INIT_CMD}"
    unset INIT_CMD
fi
```

then to launch programs I use something like:
```bash
#!/usr/bin/env bash

# terminal='alacritty'
# terminal='ghostty'
# terminal='st'
terminal='kitty'

${terminal} -e $SHELL \
  -c 'INIT_CMD="echo hello" $SHELL'
```

where `echo hello` is the "program"

Which does require starting up two shells, however, the first shell with `-c` flag is cheap.
The second shell is the login shell.
