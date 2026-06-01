CC      := gcc
CFLAGS  := -Wall -Wextra -Wpedantic -std=c17 -g
TARGET  := hello_c
SRCDIR  := src
OBJDIR  := obj
BINDIR  := bin
PYTHON  := .venv\Scripts\python.exe

SRCS    := $(wildcard $(SRCDIR)/*.c)
OBJS    := $(patsubst $(SRCDIR)/%.c, $(OBJDIR)/%.o, $(SRCS))

.PHONY: all clean run debug py py-run venv

all: $(BINDIR)/$(TARGET)

$(BINDIR)/$(TARGET): $(OBJS) | $(BINDIR)
	$(CC) $(CFLAGS) $^ -o $@

$(OBJDIR)/%.o: $(SRCDIR)/%.c | $(OBJDIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(BINDIR) $(OBJDIR):
	if not exist $@ md $@

run: all
	./$(BINDIR)/$(TARGET)

debug: all
	gdb ./$(BINDIR)/$(TARGET)

venv:
	python -m venv .venv

py: $(PYTHON)
	$(PYTHON) $(SRCDIR)/hello.py

py-run: py

clean:
	if exist $(OBJDIR) rd /s /q $(OBJDIR)
	if exist $(BINDIR) rd /s /q $(BINDIR)
