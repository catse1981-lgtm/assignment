main.out : main.o hello.o bye.o
	gcc main.o hello.o bye.o -o main.out

main.o : main.c hello.h bye.h
	gcc -c main.c

hello.o : hello.c hello.h myinfo.h
	gcc -c hello.c

bye.o : bye.c bye.h myinfo.h
	gcc -c bye.c
clean:
	rm -f *.o main.out
