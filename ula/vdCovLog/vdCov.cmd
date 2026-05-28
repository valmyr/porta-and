verdiWindowResize -win $_vdCoverage_1 "510" "154" "900" "700"
gui_set_pref_value -category {coveragesetting} -key {geninfodumping} -value 1
gui_exclusion -set_force true
verdiSetFont  -font  {DejaVu Sans}  -size  12
verdiSetFont -font "DejaVu Sans" -size "12"
gui_assert_mode -mode flat
gui_class_mode -mode hier
gui_excl_mgr_flat_list -on  0
gui_covdetail_select -id  CovDetail.1   -name   Line
verdiWindowWorkMode -win $_vdCoverage_1 -coverageAnalysis
verdiSetActWin -dock widgetDock_Message
verdiWindowResize -win $_vdCoverage_1 "505" "125" "1034" "710"
verdiSetActWin -dock widgetDock_<CovSrc.1>
verdiSetActWin -dock widgetDock_<CovDetail>
gui_run_tests_dlg
verdiDockWidgetSetCurTab -dock widgetDock_<RMSERVER>
verdiSetActWin -dock widgetDock_<RMSERVER>
verdiDockWidgetSetCurTab -dock widgetDock_<ExclMgr>
verdiSetActWin -dock widgetDock_<ExclMgr>
vdCovExit -noprompt
