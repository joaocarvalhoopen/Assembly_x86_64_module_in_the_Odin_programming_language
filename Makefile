all: assembly_x86_64_module/sum_b.o
	odin build . -out:assembly_x86_64_in_odin.exe

assembly_x86_64_module/sum.o: ./assembly_x86_64_module/sum_b.s
	gcc -c ./assembly_x86_64_module/sum_b.s -o ./assembly_x86_64_module/sum_b.o

clean:
	rm -f ./assembly_x86_64_in_odin.exe \
	      ./assembly_x86_64_module/sum_b.o

run:
	./assembly_x86_64_in_odin.exe
