# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "HEIGHT" -parent ${Page_0}
  ipgui::add_param $IPINST -name "H_BP" -parent ${Page_0}
  ipgui::add_param $IPINST -name "H_FP" -parent ${Page_0}
  ipgui::add_param $IPINST -name "H_PW" -parent ${Page_0}
  ipgui::add_param $IPINST -name "H_TOT" -parent ${Page_0}
  ipgui::add_param $IPINST -name "H_bits" -parent ${Page_0}
  ipgui::add_param $IPINST -name "QUEUE_LENGTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "Q_bits" -parent ${Page_0}
  ipgui::add_param $IPINST -name "SCREENSIZE" -parent ${Page_0}
  ipgui::add_param $IPINST -name "SIZE1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "V_BP" -parent ${Page_0}
  ipgui::add_param $IPINST -name "V_FP" -parent ${Page_0}
  ipgui::add_param $IPINST -name "V_PW" -parent ${Page_0}
  ipgui::add_param $IPINST -name "V_TOT" -parent ${Page_0}
  ipgui::add_param $IPINST -name "V_bits" -parent ${Page_0}
  ipgui::add_param $IPINST -name "WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "X_INIT" -parent ${Page_0}
  ipgui::add_param $IPINST -name "Y_INIT" -parent ${Page_0}


}

proc update_PARAM_VALUE.HEIGHT { PARAM_VALUE.HEIGHT } {
	# Procedure called to update HEIGHT when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.HEIGHT { PARAM_VALUE.HEIGHT } {
	# Procedure called to validate HEIGHT
	return true
}

proc update_PARAM_VALUE.H_BP { PARAM_VALUE.H_BP } {
	# Procedure called to update H_BP when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.H_BP { PARAM_VALUE.H_BP } {
	# Procedure called to validate H_BP
	return true
}

proc update_PARAM_VALUE.H_FP { PARAM_VALUE.H_FP } {
	# Procedure called to update H_FP when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.H_FP { PARAM_VALUE.H_FP } {
	# Procedure called to validate H_FP
	return true
}

proc update_PARAM_VALUE.H_PW { PARAM_VALUE.H_PW } {
	# Procedure called to update H_PW when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.H_PW { PARAM_VALUE.H_PW } {
	# Procedure called to validate H_PW
	return true
}

proc update_PARAM_VALUE.H_TOT { PARAM_VALUE.H_TOT } {
	# Procedure called to update H_TOT when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.H_TOT { PARAM_VALUE.H_TOT } {
	# Procedure called to validate H_TOT
	return true
}

proc update_PARAM_VALUE.H_bits { PARAM_VALUE.H_bits } {
	# Procedure called to update H_bits when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.H_bits { PARAM_VALUE.H_bits } {
	# Procedure called to validate H_bits
	return true
}

proc update_PARAM_VALUE.QUEUE_LENGTH { PARAM_VALUE.QUEUE_LENGTH } {
	# Procedure called to update QUEUE_LENGTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.QUEUE_LENGTH { PARAM_VALUE.QUEUE_LENGTH } {
	# Procedure called to validate QUEUE_LENGTH
	return true
}

proc update_PARAM_VALUE.Q_bits { PARAM_VALUE.Q_bits } {
	# Procedure called to update Q_bits when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.Q_bits { PARAM_VALUE.Q_bits } {
	# Procedure called to validate Q_bits
	return true
}

proc update_PARAM_VALUE.SCREENSIZE { PARAM_VALUE.SCREENSIZE } {
	# Procedure called to update SCREENSIZE when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.SCREENSIZE { PARAM_VALUE.SCREENSIZE } {
	# Procedure called to validate SCREENSIZE
	return true
}

proc update_PARAM_VALUE.SIZE1 { PARAM_VALUE.SIZE1 } {
	# Procedure called to update SIZE1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.SIZE1 { PARAM_VALUE.SIZE1 } {
	# Procedure called to validate SIZE1
	return true
}

proc update_PARAM_VALUE.V_BP { PARAM_VALUE.V_BP } {
	# Procedure called to update V_BP when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.V_BP { PARAM_VALUE.V_BP } {
	# Procedure called to validate V_BP
	return true
}

proc update_PARAM_VALUE.V_FP { PARAM_VALUE.V_FP } {
	# Procedure called to update V_FP when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.V_FP { PARAM_VALUE.V_FP } {
	# Procedure called to validate V_FP
	return true
}

proc update_PARAM_VALUE.V_PW { PARAM_VALUE.V_PW } {
	# Procedure called to update V_PW when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.V_PW { PARAM_VALUE.V_PW } {
	# Procedure called to validate V_PW
	return true
}

proc update_PARAM_VALUE.V_TOT { PARAM_VALUE.V_TOT } {
	# Procedure called to update V_TOT when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.V_TOT { PARAM_VALUE.V_TOT } {
	# Procedure called to validate V_TOT
	return true
}

proc update_PARAM_VALUE.V_bits { PARAM_VALUE.V_bits } {
	# Procedure called to update V_bits when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.V_bits { PARAM_VALUE.V_bits } {
	# Procedure called to validate V_bits
	return true
}

proc update_PARAM_VALUE.WIDTH { PARAM_VALUE.WIDTH } {
	# Procedure called to update WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.WIDTH { PARAM_VALUE.WIDTH } {
	# Procedure called to validate WIDTH
	return true
}

proc update_PARAM_VALUE.X_INIT { PARAM_VALUE.X_INIT } {
	# Procedure called to update X_INIT when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.X_INIT { PARAM_VALUE.X_INIT } {
	# Procedure called to validate X_INIT
	return true
}

proc update_PARAM_VALUE.Y_INIT { PARAM_VALUE.Y_INIT } {
	# Procedure called to update Y_INIT when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.Y_INIT { PARAM_VALUE.Y_INIT } {
	# Procedure called to validate Y_INIT
	return true
}


proc update_MODELPARAM_VALUE.WIDTH { MODELPARAM_VALUE.WIDTH PARAM_VALUE.WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.WIDTH}] ${MODELPARAM_VALUE.WIDTH}
}

proc update_MODELPARAM_VALUE.H_FP { MODELPARAM_VALUE.H_FP PARAM_VALUE.H_FP } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.H_FP}] ${MODELPARAM_VALUE.H_FP}
}

proc update_MODELPARAM_VALUE.H_PW { MODELPARAM_VALUE.H_PW PARAM_VALUE.H_PW } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.H_PW}] ${MODELPARAM_VALUE.H_PW}
}

proc update_MODELPARAM_VALUE.H_BP { MODELPARAM_VALUE.H_BP PARAM_VALUE.H_BP } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.H_BP}] ${MODELPARAM_VALUE.H_BP}
}

proc update_MODELPARAM_VALUE.H_TOT { MODELPARAM_VALUE.H_TOT PARAM_VALUE.H_TOT } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.H_TOT}] ${MODELPARAM_VALUE.H_TOT}
}

proc update_MODELPARAM_VALUE.H_bits { MODELPARAM_VALUE.H_bits PARAM_VALUE.H_bits } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.H_bits}] ${MODELPARAM_VALUE.H_bits}
}

proc update_MODELPARAM_VALUE.HEIGHT { MODELPARAM_VALUE.HEIGHT PARAM_VALUE.HEIGHT } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.HEIGHT}] ${MODELPARAM_VALUE.HEIGHT}
}

proc update_MODELPARAM_VALUE.V_FP { MODELPARAM_VALUE.V_FP PARAM_VALUE.V_FP } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.V_FP}] ${MODELPARAM_VALUE.V_FP}
}

proc update_MODELPARAM_VALUE.V_PW { MODELPARAM_VALUE.V_PW PARAM_VALUE.V_PW } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.V_PW}] ${MODELPARAM_VALUE.V_PW}
}

proc update_MODELPARAM_VALUE.V_BP { MODELPARAM_VALUE.V_BP PARAM_VALUE.V_BP } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.V_BP}] ${MODELPARAM_VALUE.V_BP}
}

proc update_MODELPARAM_VALUE.V_TOT { MODELPARAM_VALUE.V_TOT PARAM_VALUE.V_TOT } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.V_TOT}] ${MODELPARAM_VALUE.V_TOT}
}

proc update_MODELPARAM_VALUE.V_bits { MODELPARAM_VALUE.V_bits PARAM_VALUE.V_bits } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.V_bits}] ${MODELPARAM_VALUE.V_bits}
}

proc update_MODELPARAM_VALUE.SCREENSIZE { MODELPARAM_VALUE.SCREENSIZE PARAM_VALUE.SCREENSIZE } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.SCREENSIZE}] ${MODELPARAM_VALUE.SCREENSIZE}
}

proc update_MODELPARAM_VALUE.X_INIT { MODELPARAM_VALUE.X_INIT PARAM_VALUE.X_INIT } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.X_INIT}] ${MODELPARAM_VALUE.X_INIT}
}

proc update_MODELPARAM_VALUE.Y_INIT { MODELPARAM_VALUE.Y_INIT PARAM_VALUE.Y_INIT } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.Y_INIT}] ${MODELPARAM_VALUE.Y_INIT}
}

proc update_MODELPARAM_VALUE.SIZE1 { MODELPARAM_VALUE.SIZE1 PARAM_VALUE.SIZE1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.SIZE1}] ${MODELPARAM_VALUE.SIZE1}
}

proc update_MODELPARAM_VALUE.QUEUE_LENGTH { MODELPARAM_VALUE.QUEUE_LENGTH PARAM_VALUE.QUEUE_LENGTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.QUEUE_LENGTH}] ${MODELPARAM_VALUE.QUEUE_LENGTH}
}

proc update_MODELPARAM_VALUE.Q_bits { MODELPARAM_VALUE.Q_bits PARAM_VALUE.Q_bits } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.Q_bits}] ${MODELPARAM_VALUE.Q_bits}
}

