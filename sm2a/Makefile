#Diretórios Base
RTL_DIR=rtl
TB_DIR=tb
INCLUDE_DIR=include
SIM_DIR=sim
#Arquivos
RTL_FILES=$(RTL_DIR)/sm2a.sv
PKG_FILES=$(INCLUDE_DIR)/pkg_fsm.sv
TB_FILES=$(TB_DIR)/tb_sm2a.sv
#Top do testbench
TOP=tb_sm2a

#Passo 1: Verificação de Sintaxe

syntax:
	cd $(SIM_DIR)				&& \
		 vlogan -full64 		\
		 -sverilog			    \
		 -kdb     			    \
		 +lint=all			    \
		 ../$(PKG_FILES)	    \
		 ../$(RTL_FILES)	    \
		 ../$(TB_FILES)
#Passo 2: Compilação/Elaboração
compile:syntax
	cd $(SIM_DIR) 				  &&\
	vcs -full64 				\
	-debug_access+all 			\
	-kdb $(TOP)
#Passo 3: Rodar Simulação
run:compile
	cd $(SIM_DIR) && \
	./simv
#Passo 4: Abrir o waveform no Verdi
waves:
	cd $(SIM_DIR) &&\
	verdi -ssf waves.fsdb &
#Limpeza
clean:
	cd $(SIM_DIR) &&\
	rm -rf *