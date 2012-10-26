OS = $(shell uname -s)
ifeq "$(OS)" "Linux"
CFLAGS = -D__LINUX__ -g
else
CFLAGS = -D__SOLARIS__ -g
endif

all: fardump fssum

fardump: fardump.c
	gcc -Wall fardump.c -o fardump

fssum: fssum.c
	gcc -Wall $(CFLAGS) fssum.c -o fssum -lssl -lcrypto

clean:
	rm -rf fardump fssum *.o
