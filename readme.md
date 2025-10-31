## 使用TCL命令管理/重建Vivado工程

使用tcl脚本可以更方便的管理工程代码，减少冗余工程文件。

在本示例中，工程目录下有以下文件夹，其中build文件夹是执行重建工程的tcl脚本的地方，
工程文件也将在该文件中生成。build文件夹中的生成的文件作为临时文件不需要使用git管理。

```
.
├── build
├── coe
├── constrs
├── doc
├── ip
├── rtl
├── sim
└── tcl
```

其他文件根据名称分类存放各类工程文件。coe中存放存储器初始化文件，constrs中存放约束文件，
doc中存放相关说明文档，ip中存放ip核文件，rtl中存放verilog、vhdl等rtl代码，sim存放仿真
相关代码文件，tcl存放脚本。

在本示例的tcl中有两个tcl文件可用于重建工程文件，lcd_colortogray_manual.tcl是一个手写的
简化脚本文件，lcd_colortogray_write_tcl.tcl是在原始vivado工程中通过write_project_tcl命
令或"File->Project->Write tcl.."生成的一个脚本。

1. [Using Non-Project Mode](https://docs.xilinx.com/r/2021.2-English/ug892-vivado-design-flows-overview/Using-Non-Project-Mode)
2. [Creating Vivado IP the Smart Tcl Way ](https://grittyengineer.com/creating-vivado-ip-the-smart-tcl-way/)
3. [EDA工具链：用脚本轻松生成vivado FPGA工程](https://mp.weixin.qq.com/s/2VmpEMsQIT81c9CRBpVMsA)