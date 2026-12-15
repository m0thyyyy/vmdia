#!/usr/bin/env bash

VBoxManage list vms | while IFS= read -r line; do

    name=$(printf '%s\n' "$line" | sed -n 's/^"\([^"]*\)".*/\1/p')

    if [ -z "$name" ]; then
        continue
    fi

    echo "╔════════════════════════════╗"
    echo "  VM: $name"
    echo "╚════════════════════════════╝"

    VBoxManage showvminfo "$name" --machinereadable | grep "nic"
done
