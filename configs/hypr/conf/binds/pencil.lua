local bind = require("conf.functions")

bind.add("SUPER + mouse:274", hl.dsp.exec_cmd("HYPRSHOT_DIR=$HOME/Pictures/Screenshots hyprshot -m region"))
