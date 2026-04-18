<template>
	<el-container>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="createPortal">创建</el-button>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
			</div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="门户名称"></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="portalId" @selection-change="selectionChange" stripe remoteSort remoteFilter>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="门户标题" prop="title" width="150"></el-table-column>
				<el-table-column label="当前状态" prop="status" width="100">
					<template #default="scope">
						<el-tag v-if="scope.row.status=='1'" type="success" effect="dark">启用</el-tag>
						<el-tag v-else type="info" effect="dark">禁用</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="创建时间" prop="createTime" width="150"></el-table-column>
				<el-table-column label="创建人" prop="userName" width="100"></el-table-column>
				<el-table-column label="门户说明" prop="remark" width="400" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="250">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)">编辑</el-button>
							<el-popconfirm title="确定删除吗？" @confirm="table_del(scope.row, scope.$index)">
								<template #reference>
									<el-button text type="primary" size="small">删除</el-button>
								</template>
							</el-popconfirm>
							<el-button text type="primary" size="small" @click="designer(scope.row, scope.$index)">设计</el-button>
							<el-button text type="primary" size="small" @click="preview(scope.row, scope.$index)">预览</el-button>
						</el-button-group>
					</template>
				</el-table-column>
			</scTable>
		</el-main>
	</el-container>
	<saveDialog v-if="dialog.save" ref="saveDialog" @success="handleSaveSuccess" @closed="dialog.save=false"></saveDialog>
	<preview v-if="dialog.previewSave" ref="detailsDialog" @closed="dialog.previewSave=false"></preview>
</template>

<script>
import saveDialog from './save'
import preview from './preview'
export default {
	name: 'Portal Manager',
	components: {
		saveDialog,
		preview
	},
	data() {
		return {
			dialog: {
				save: false,
				previewSave:false
			},
			apiObj: this.$API.system.sysPortal.getAllSysPortalList,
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
		createPortal() {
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
		designer(row){
			this.$nextTick(() => {
				window.open('/#/setting/portal/designer?portalId=' +row.portalId+"&ddtab=true", "_blank");
			})
		},
		preview(row){
			this.$nextTick(() => {
				window.open('/#/setting/portal/preview?portalId=' +row.portalId+"&ddtab=true", "_blank");
			})
		},
		//删除
		async table_del(row) {
			var reqData = {portalId: row.portalId}
			var res = await this.$API.system.sysPortal.deleteSysPortal.post(reqData);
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
				let idArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					idArr.push(this.selection[i].portalId);
				}
				const loading = this.$loading();
				var res = await this.$API.system.sysPortal.deleteSysPortalByIds.post({ids: idArr});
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
