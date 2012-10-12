all: fitsparse

fitsparse: fitsparse.c
	gcc -Wall fitsparse.c -o fitsparse
