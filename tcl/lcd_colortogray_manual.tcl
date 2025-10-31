# ======================================================
# Vivado Project Create Script
# ======================================================

# 工程信息
set CURRENT_DIR [pwd]
set proj_name "lcd_colortorgb"
set proj_dir "${proj_name}"
set part_name "xc7z020clg400-2"
set top_module "lcd_rgb_colorbar"

# 创建新工程（如已存在则覆盖）
if { [file exists $proj_dir] } {
    puts "==> Removing existing project directory..."
    file delete -force $proj_dir
}
create_project $proj_name $proj_dir -part $part_name
puts "==> Project created: $proj_name"

# 添加源文件
add_files ../rtl

# 设置全局 include
# set_property is_global_include true [get_files ../../../design/incl/sata_wrapper_define.svh]

# 添加约束文件
add_files -fileset constrs_1 -norecurse ../constrs/lcd_rgb_colorbar.xdc

# 添加 IP（xci）
# 需要更新COE文件的路径，使用import_files，会将ip文件复制到工程文件夹中
import_files -fileset sources_1 ../ip/blk_mem_gen_0/blk_mem_gen_0.xci
set_property -dict [list CONFIG.Coe_File [file normalize "../coe/ai.coe"]] [get_ips blk_mem_gen_0]
reset_target all [get_ips blk_mem_gen_0]
generate_target all [get_ips blk_mem_gen_0]
# 不需要更新COE文件的路径，可以add_files
# add_files -fileset sources_1 ./ip/blk_mem_gen_0/blk_mem_gen_0.xci

# 导出 IP 用户文件
export_ip_user_files -of_objects [get_ips blk_mem_gen_0] -force -quiet

# 设置顶层模块
set_property top $top_module [current_fileset]

# 更新编译顺序
update_compile_order -fileset sources_1

puts "==> Project setup complete."