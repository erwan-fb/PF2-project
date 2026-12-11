.PHONY: all build watch fmt test utop clean

all: build

build:
	dune build bin/spin.exe

# boucle automatique de mise en forme, typage et jeu des tests
# (declenche a chaque sauvegarde)
watch:
	dune build --watch @check @fmt @runtest --auto-promote --diff-command=-

fmt:
	dune fmt

test:
	dune test 

utop:
	dune utop --profile release

clean:
	dune clean
	-rm -f ./spin 
