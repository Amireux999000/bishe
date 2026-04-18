<template>
	<el-container>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="add"></el-button>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
				<el-button type="primary" plain :disabled="selection.length!=1" @click="permission">权限设置</el-button>
			</div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="角色名称" clearable></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="roleId" @selection-change="selectionChange" stripe>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="角色名称" prop="label" width="150"></el-table-column>
				<el-table-column label="别名" prop="alias" width="200"></el-table-column>
				<el-table-column label="状态" prop="status" width="80">
					<template #default="scope">
						<el-switch v-model="scope.row.status" @change="changeSwitch($event, scope.row)" :loading="scope.row.$switch_status" active-value="1" inactive-value="0"></el-switch>
					</template>
				</el-table-column>
				<el-table-column label="校验状态" prop="remark" width="100">
					<template #default="scope">
						<el-tag type="success" v-if="(scope.row.signature==scope.row.md5)">校验成功</el-tag>
						<el-tag type="danger" v-else>校验失败</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="创建时间" prop="createTime" width="180"></el-table-column>
				<el-table-column label="备注" prop="remark" min-width="150"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="170">
					<template #default="scope">
						<el-button-group>
							<el-popconfirm title="确定要克隆吗？" @confirm="clone(scope.row, scope.$index)">
								<template #reference>
								<el-button text type="primary" size="small">克隆</el-button>
								</template>
							</el-popconfirm>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)">编辑</el-button>
							<el-popconfirm title="确定删除吗？" @confirm="table_del(scope.row, scope.$index)">
								<template #reference>
									<el-button text type="primary" size="small">删除</el-button>
								</template>
							</el-popconfirm>
						</el-button-group>
					</template>
				</el-table-column>

			</scTable>
		</el-main>
	</el-container>

	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSaveSuccess" @closed="dialog.save=false"></save-dialog>

	<permission-dialog v-if="dialog.permission" ref="permissionDialog" @success="handleSaveSuccess" @closed="dialog.permission=false"></permission-dialog>

</template>

<script>
import saveDialog from './save'
import permissionDialog from './permission'
export default {
	name: 'role',
	components: {
		saveDialog,
		permissionDialog
	},
	data() {
		return {
			dialog: {
				save: false,
				permission: false
			},
			apiObj: this.$API.system.userRole.list,
			selection: [],
			search: {
				keyword: null
			}
		}
	},
	mounted() {
	},
	methods: {
		//添加
		add() {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open()
			})
		},
		//编辑
		table_edit(row) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open('edit').setData(row)
			})
		},
		async clone(row)
		{
			var res = await this.$API.system.userRole.cloneUserRole.post({roleId:row.roleId});
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//权限设置
		permission() {
			this.dialog.permission = true
			this.$nextTick(() => {
				var roleIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					roleIdArr.push(this.selection[i].roleId);
				}
				var roleId = roleIdArr.join(",");
				this.$refs.permissionDialog.open(roleId)
			})
		},
		//删除
		async table_del(row) {
			var reqData = {roleId: row.roleId}
			var res = await this.$API.system.userRole.delete.post(reqData);
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success("删除成功")
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async deleteUserRoleByIds(params) {
			const loading = this.$loading();
			var res = await this.$API.system.userRole.deleteUserRoleByIds.post(params);
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
			loading.close();
		},
		//批量删除
		async batch_del() {
			await this.$confirm(`确定删除选中的 ${this.selection.length} 项吗？`, '提示', {
				type: 'warning'
			}).then(() => {
				var roleIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					roleIdArr.push(this.selection[i].roleId);
				}
				this.deleteUserRoleByIds({ids: roleIdArr});
			}).catch(() => {

			})
		},
		//表格选择后回调事件
		selectionChange(selection) {
			this.selection = selection;
		},
		//表格内开关
		async changeSwitch(val, row) {
			row.status = row.status == '1' ? '0' : '1'
			row.$switch_status = true;
			delete row.$switch_status;
			row.status = val;
			var res = await this.$API.system.userRole.update.post({roleId: row.roleId, status: row.status});
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//搜索
		async upsearch() {
			this.$refs.table.upData(this.search)
		},
		//根据ID获取树结构
		filterTree(roleId) {
			var target = null;

			function filter(tree) {
				tree.forEach(item => {
					if (item.roleId == roleId) {
						target = item
					}
					if (item.children) {
						filter(item.children)
					}
				})
			}

			filter(this.$refs.table.tableData)
			return target
		},
		//本地更新数据
		handleSaveSuccess() {
			this.$refs.table.refresh()
		}
	}
}
</script>

<style>
</style>
