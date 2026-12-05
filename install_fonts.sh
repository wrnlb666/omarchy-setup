#!/usr/bin/env bash

# install fonts
echo '[INFO] Installing Maple Mono NF CN font'
omarchy-pkg-add maplemono-nf-cn-basic && omarchy-font-set 'Maple Mono NF CN'
