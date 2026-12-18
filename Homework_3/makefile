FC = gfortran
FFLAGS = -fimplicit-none -g -fbounds-check
TARGET = demo.exe
OBJS = types.o records.o tools.o main.o

.PHONY: all run clean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(FC) $(FFLAGS) -o $@ $(OBJS)

types.o: types.f90
	$(FC) $(FFLAGS) -c types.f90

records.o: types.o records.f90
	$(FC) $(FFLAGS) -c records.f90

tools.o: types.o records.o tools.f90
	$(FC) $(FFLAGS) -c tools.f90

main.o: types.o records.o tools.o main.f90
	$(FC) $(FFLAGS) -c main.f90

run: $(TARGET)
	.\$(TARGET)

clean:
	-del /Q /F *.o *.mod $(TARGET) 2>nul
