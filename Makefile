CC := gcc
CFLAGS := -Wall -Wextra -pedantic -std=c11
TARGET := main

SRCS := main.c soma.c subtrai.c fatorial.c maximo.c minimo.c potencia.c

OBJS := $(SRCS:.c=.o)

.PHONY: all clean run
all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $@

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

main.o: main.c soma.h subtrai.h fatorial.h maximo.h minimo.h potencia.h
soma.o: soma.c soma.h
subtrai.o: subtrai.c subtrai.h
fatorial.o: fatorial.c fatorial.h
maximo.o: maximo.c maximo.h
minimo.o: minimo.c minimo.h
potencia.o: potencia.c potencia.h

ifeq ($(OS),Windows_NT)
RUN_CMD := .\$(TARGET).exe
else
RUN_CMD := ./$(TARGET)
endif

run: $(TARGET)
	$(RUN_CMD)

clean:
	rm -f $(OBJS) $(TARGET)
