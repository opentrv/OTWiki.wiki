#!/bin/sh

find *.png -exec pngcrush -ow --brute {} \;
