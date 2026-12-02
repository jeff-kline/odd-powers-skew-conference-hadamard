.PHONY: paper verify verify-full
export SOURCE_DATE_EPOCH = 1796179200
export FORCE_SOURCE_DATE = 1
export TZ = UTC

paper:
	@mkdir -p build
	pdflatex -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	pdflatex -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	cp build/main.pdf paper/main.pdf

build/check: evidence/check.cpp
	@mkdir -p build
	$(CXX) $(CPPFLAGS) -O3 $(CXXFLAGS) -std=c++20 $< -o $@ $(LDFLAGS) $(LDLIBS)

verify: build/check
	sh evidence/check-tower.sh

verify-full: verify
	sh verify.sh > build/full.log
	diff -u evidence/density-full.log build/full.log
	@echo 'All fifteen full real Gram checks MATCH'
