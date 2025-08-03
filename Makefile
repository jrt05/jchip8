
CCFLAGS=-Wall -g
CC=g++
INCLUDE=./SDL3-devel-3.2.16-1/

all: jchip8

jchip8: main.o
	$(CC) -o jchip8 main.o

main.o: main.cc main.h
	$(CC) $(CCFLAGS) -c -o main.o main.cc -I $(INCLUDE)

clean:
	rm *.o jchip8
