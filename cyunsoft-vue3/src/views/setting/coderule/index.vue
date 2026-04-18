<template>
	<el-container>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="add">创建</el-button>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
			</div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="规则名称"></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="ruleId" @selection-change="selectionChange" stripe remoteSort remoteFilter>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="规则名称" prop="title" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="编号规则" prop="model" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="起始序号" prop="startNo" width="100"></el-table-column>
				<el-table-column label="当前值" prop="currentValue" width="100"></el-table-column>
				<el-table-column label="序列长度" prop="numLength" width="100">
					<template #default="scope">
						{{scope.row.numLength}}位
					</template>
				</el-table-column>
				<el-table-column label="备注" prop="remark" width="300"></el-table-column>
				<el-table-column label="重置规则" prop="resetRule" width="100">
					<template #default="scope">
						<el-button type="primary" size="small" round v-if="scope.row.resetRule==='0'">不重置</el-button>
						<el-button type="success" size="small" round v-else-if="scope.row.resetRule==='1'">按年重置</el-button>
						<el-button type="warning" size="small" round v-else-if="scope.row.resetRule==='2'">按月重置</el-button>
						<el-button type="danger" size="small" round v-else-if="scope.row.resetRule==='3'">按日重置</el-button>
						<el-button type="info" size="small" round v-else>未知</el-button>
					</template>
				</el-table-column>
				<el-table-column label="创建时间" prop="createTime" width="150"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="210">
					<template #default="scope">
						<el-button-group>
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
</template>

<script>
import saveDialog from './save'
export default {
	name: 'sys code rule',
	components: {
		saveDialog,
	},
	data() {
		return {
			dialog: {
				save: false,
				detailsSave:false
			},
			apiObj: this.$API.system.sysCodeRule.getSysCodeRuleList,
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
		//查看
		table_show(row) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open("setting").setData(row)
			})
		},
		//删除
		async table_del(row) {
			var reqData = {ruleId: row.ruleId}
			var res = await this.$API.system.sysCodeRule.deleteSysCodeRule.post(reqData);
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success("删除成功")
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//批量删除
		async batch_del() {
			await this.$confirm(`确定删除选中的 ${this.selection.length} 项吗？`, '提示', {
				type: 'warning'
			}).then(async() => {
				var ruleIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					ruleIdArr.push(this.selection[i].ruleId);
				}
				const loading = this.$loading();
				var res = await this.$API.system.sysCodeRule.deleteSysCodeRuleByIds.post({ids: ruleIdArr});
				if (res.code == 200) {
					this.$refs.table.refresh()
					this.$message.success(res.message)
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
				loading.close();
			}).catch(() => {

			})
		},
		//表格选择后回调事件
		selectionChange(selection) {
			this.selection = selection;
		},
		//搜索
		async upsearch() {
			this.$refs.table.upData(this.search)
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
