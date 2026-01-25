#!/bin/bash
source ~/.pink.start

# 1. remove white dots 
opening s.pgm se.pgm s_open.pgm

# 2. remove black dots 
closing s_open.pgm se.pgm s_clean.pgm

# display s_clean.pgm