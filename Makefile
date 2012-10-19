OS = $(shell uname -s)
ifeq "$(OS)" "Linux"
CFLAGS = -D__LINUX__
else
CFLAGS = -D__SOLARIS__
endif

all: fitsparse fssum

fitsparse: fitsparse.c
	gcc -Wall fitsparse.c -o fitsparse

fssum: fssum.c
	gcc -Wall $(CFLAGS) fssum.c -o fssum -lssl -lcrypto
