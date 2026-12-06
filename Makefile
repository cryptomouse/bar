
INDIR=./src
OUTDIR=./out

# output dir prefix
MODESTPREFIX=$(OUTDIR)/modest
CPREFIX=$(OUTDIR)/c
LLVMPREFIX = $(OUTDIR)/llvm
# модули библиотеки Modest, которые собираются вместе с программой
FS = $(MODEST_LIB)/fs.modest
DATETIME = $(MODEST_LIB)/lightfood/datetime.modest
C_OPTIONS = -std=c11 -Wall -Wextra -pedantic -Wno-unused-variable -Wno-unused-parameter


.PHONY: all, clean, Modest, LLVM, C


test: Modest LLVM C


Modest:
	modest -o $(MODESTPREFIX)/main -mbackend=modest $(INDIR)/main.modest
	modest -o $(MODESTPREFIX)/bar -mbackend=modest $(INDIR)/bar.modest
	modest -o $(MODESTPREFIX)/fs -mbackend=modest $(FS)
	modest -o $(MODESTPREFIX)/datetime -mbackend=modest $(DATETIME)


LLVM:
	modest -o $(LLVMPREFIX)/main -mbackend=llvm $(INDIR)/main.modest
	modest -o $(LLVMPREFIX)/bar -mbackend=llvm $(INDIR)/bar.modest
	modest -o $(LLVMPREFIX)/fs -mbackend=llvm $(FS)
	modest -o $(LLVMPREFIX)/datetime -mbackend=llvm $(DATETIME)
	clang -o bar $(LLVMPREFIX)/main.ll $(LLVMPREFIX)/bar.ll $(LLVMPREFIX)/fs.ll $(LLVMPREFIX)/datetime.ll


C:
	modest -o $(CPREFIX)/main -mbackend=c11 $(INDIR)/main.modest
	modest -o $(CPREFIX)/bar -mbackend=c11 $(INDIR)/bar.modest
	modest -o $(CPREFIX)/fs -mbackend=c11 $(FS)
	modest -o $(CPREFIX)/datetime -mbackend=c11 $(DATETIME)
	clang -o bar $(C_OPTIONS) $(CPREFIX)/main.c $(CPREFIX)/bar.c $(CPREFIX)/fs.c $(CPREFIX)/datetime.c


clean:
	rm *.o

