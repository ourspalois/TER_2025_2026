TARGET = tb_multiplier
LIB = RTL_LIB
RUN_TIME = 100ms

# List of source files
SOURCES = \
	multiplier.sv \
	multiplier_tb.sv

#RUN
all : init compile run
gui : init compile run_gui
multicore : init compile compile_multi run_multi 

run:
	@echo '*********'
	@echo '** RUN **'
	@echo '*********'
	vsim -c -vopt -printsimstats -lib $(LIB) -do "run $(RUN_TIME)" $(TARGET) 
run_gui:
	@echo '*********'
	@echo '** RUN **'
	@echo '*********'
	vsim -vopt -printsimstats -voptargs=+acc -do wave/wave.do -lib $(LIB) $(TARGET) 

run_multi:
	@echo '*********'
	@echo '** RUN **'
	@echo '*********'
	vsim -c -mc2 -vopt -printsimstats -lib $(LIB) $(TB)_multi

#INIT
init :
	@echo '**********'
	@echo '** INIT **'
	@echo '**********'
	@pkill vsim || true
	if [ -d $(LIB) ]; then \
	    rm -r $(LIB) ; \
	fi 
	vlib $(LIB)

#RTL
compile :
	@echo '*********'
	@echo '** RTL **'
	@echo '*********'
	vlog -work $(LIB) $(SOURCES)

compile_multi : 
	mc2com -work $(LIB) $(TB) -o $(TB)_multi -mc2numpart 3

#CLEAN
clean :
	@echo '***********'
	@echo '** CLEAN **'
	@echo '***********'
	@rm -rf $(LIB) transcript *.wlf modelsim.ini *.vstf *.log *.txt
