CC ?= cc
CFLAGS ?= -std=c99 -Wall -Wextra -Werror

.PHONY: check clean

check: test/test
	./test/test

test/test: test/test.c json.c json.h
	$(CC) $(CFLAGS) -o $@ test/test.c json.c

clean:
	rm -f test/test
