simSetSimulator "-vcssv" -exec \
           "/home/valmir.silva/atividades_ci_expert/porta-and/ula/simv" -args
debImport "-dbdir" \
          "/home/valmir.silva/atividades_ci_expert/porta-and/ula/simv.daidir"
debLoadSimResult /home/valmir.silva/atividades_ci_expert/porta-and/ula/waves.fsdb
wvCreateWindow
verdiSetActWin -win $_nWave2
verdiWindowResize -win $_Verdi_1 "505" "125" "900" "700"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiInvokeApp -vdCov
verdiSetActWin -win $_nWave2
debExit
