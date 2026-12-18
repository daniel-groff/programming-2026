FC = gfortran
FFLAGS = -g -fcheck=bounds

all_objs = types.o tools.o mathfun.o main.o

demo: $(all_objs)
	$(FC) $(all_objs) -o demo

types.o: types.f90 Makefile
	$(FC) $(FFLAGS) -c types.f90

tools.o: tools.f90 types.o Makefile
	$(FC) $(FFLAGS) -c tools.f90

mathfun.o: mathfun.f90 types.o Makefile
	$(FC) $(FFLAGS) -c mathfun.f90

main.o: main.f90 types.o tools.o mathfun.o Makefile
	$(FC) $(FFLAGS) -c main.f90
