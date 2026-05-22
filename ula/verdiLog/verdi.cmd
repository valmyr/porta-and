verdiSetActWin -dock widgetDock_<Watch>
simSetSimulator "-vcssv" -exec \
           "/home/valmir.silva/atividades_ci_expert/porta-and/ula/simv" -args
debImport "-dbdir" \
          "/home/valmir.silva/atividades_ci_expert/porta-and/ula/simv.daidir"
debLoadSimResult /home/valmir.silva/atividades_ci_expert/porta-and/ula/waves.fsdb
wvCreateWindow
verdiSetActWin -win $_nWave2
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_ula"
verdiSetActWin -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_ula/a\[15:0\]} -height 16 \
{/tb_ula/b\[15:0\]} -height 16 \
{/tb_ula/op\[2:0\]} -height 16 \
{/tb_ula/result\[15:0\]} -height 16 \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 1 2 3 4 )} 
wvSetPosition -win $_nWave2 {("G1" 4)}
wvGetSignalClose -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvScrollDown -win $_nWave2 0
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvSetCursor -win $_nWave2 4800.436047 -snap {("G2" 0)}
wvSetCursor -win $_nWave2 4932.558140 -snap {("G1" 3)}
wvSetCursor -win $_nWave2 5681.250000 -snap {("G1" 3)}
wvSetCursor -win $_nWave2 5945.494186 -snap {("G1" 4)}
wvSetCursor -win $_nWave2 5769.331395 -snap {("G1" 4)}
wvSetCursor -win $_nWave2 23914.098837 -snap {("G1" 2)}
wvSetCursor -win $_nWave2 32678.197674 -snap {("G1" 3)}
wvSetCursor -win $_nWave2 42675.436047 -snap {("G1" 3)}
wvSetCursor -win $_nWave2 52144.186047 -snap {("G1" 3)}
debExit
