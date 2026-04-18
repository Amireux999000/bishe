<template>
	<el-container>
		<el-aside width="200px" v-loading="showGrouploading">
			<el-container>
				<el-header>
					<el-input placeholder="输入关键字进行过滤" v-model="groupFilterText" clearable></el-input>
				</el-header>
				<el-main class="nopadding">
					<el-tree ref="fixedSort" class="menu" node-key="sortId" :data="fixedSortList" :props="groupsProps" :current-node-key="''" :highlight-current="true" :expand-on-click-node="false"
							 :filter-node-method="groupFilterNode" @node-click="groupClick">
						<template #default="{node, data}">
							<span class="custom-tree-node">
								<span class="label">{{ node.label }}</span>
								<span class="code">{{ data.code }}</span>
								<span class="do">
									<el-button-group>
										<el-button icon="el-icon-edit" size="small" @click.stop="fixedSortEdit(data)"></el-button>
										<el-button icon="el-icon-delete" size="small" @click.stop="fixedSortDel(node, data)"></el-button>
									</el-button-group>
								</span>
							</span>
						</template>

					</el-tree>
				</el-main>
				<el-footer style="height:51px;">
					<el-button type="primary" size="small" icon="el-icon-plus" style="width: 100%;" @click="addFixedSort">添加分类</el-button>
				</el-footer>
			</el-container>
		</el-aside>
		<el-container>
			<el-header>
				<div class="left-panel">
					<el-button type="primary" icon="el-icon-plus" @click="addFixedRecord">创建</el-button>
					<sc-upload-file :apiObj="this.$API.office.fixed.importFixedInfo" v-model="fileList" :limit="1" accept=".xml" style="margin:0px 10px 0px 10px;"
									:on-success="importFixedInfoRefresh"
									:show-file-list="false">
						<el-button type="success" icon="sc-icon-download">导入</el-button>
					</sc-upload-file>

					<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
				</div>
				<div class="right-panel">
					<div class="right-panel-search">
						<el-input v-model="search.keyword" placeholder="名称 / 编号" clearable></el-input>
						<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
					</div>
				</div>
			</el-header>
			<el-main class="nopadding">
				<scTable ref="table" :apiObj="apiObj" row-key="assetsId" @selection-change="selectionChange" stripe remoteSort>
					<el-table-column type="selection" width="50"></el-table-column>
					<el-table-column label="#" type="index" width="50"></el-table-column>
					<el-table-column label="资产编号" prop="assetsCode" width="100" sortable='custom'></el-table-column>
					<el-table-column label="资产名称" prop="assetsName" width="200" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="使用部门" prop="ownDeptName" width="100" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="资产分类" prop="sortName" width="100" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="品牌" prop="brand" width="150" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="规格型号" prop="model" width="200" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="采购价格" prop="purchasePrice" width="100">
						<template #default="scope">
							{{scope.row.purchasePrice}}/{{scope.row.unitName}}
						</template>
					</el-table-column>
					<el-table-column label="当前状态" prop="status" width="100">
						<template #default="scope">
							<el-tag type="success" effect="dark" v-if="scope.row.status=='0'">空闲中</el-tag>
							<el-tag type="warning" effect="dark" v-else-if="scope.row.status=='1'">使用中</el-tag>
							<el-tag type="danger" effect="dark" v-else-if="scope.row.status=='2'">维修中</el-tag>
							<el-tag type="info" effect="dark" v-else-if="scope.row.status=='3'">已报废</el-tag>
						</template>
					</el-table-column>
					<el-table-column label="备注" prop="remark" width="300" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="操作" fixed="right" align="right" width="220">
						<template #default="scope">
							<el-button-group>
								<el-button text type="primary" size="small" @click="setRecover(scope.row, scope.$index)" v-if="scope.row.status=='1'">收回</el-button>
								<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)">编辑</el-button>
								<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
								<el-popconfirm title="确定删除吗？此操作不可恢复！" @confirm="table_del(scope.row, scope.$index)">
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
	</el-container>
	<fixed-sort v-if="dialog.fixedSort" ref="fixedSortDialog" @success="handleSortSuccess" @closed="dialog.fixedSort=false"></fixed-sort>
	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSuccess" @closed="dialog.save=false"></save-dialog>
	<fixed-details v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></fixed-details>
</template>
<script>

import saveDialog from "./save";
import FixedSort from "@/views/office/fixed/enter/fixedSort";
import FixedDetails from "@/views/office/fixed/fixedDetails";

export default {
	name: 'Fixed Enter',
	components: {
		FixedDetails,
		FixedSort,
		saveDialog
	},
	data() {
		return {
			apiObj: this.$API.office.fixed.getFixedAssetsList,
			selection: [],
			dialog: {
				fixedSort: false,
				save: false,
			},
			showGrouploading: false,
			groupFilterText: '',
			fileList:[],
			fixedSortList: [],
			groupsProps: {
				label: "sortName",
				value: "sortId"
			},
			search: {
				keyword: null
			}
		}
	},
	watch: {
		groupFilterText(val) {
			this.$refs.fixedSort.filter(val);
		}
	},
	mounted() {
		this.getFixedAssetsSortGroup()
	},
	methods: {
		//加载树数据
		async getFixedAssetsSortGroup() {
			this.showGrouploading = true;
			var res = await this.$API.office.fixed.getFixedAssetsSortTree.get();
			this.showGrouploading = false;
			this.fixedSortList = res.data;
		},
		//树过滤
		groupFilterNode(value, data) {
			if (!value) return true;
			return data.sortName.indexOf(value) !== -1;
		},
		//树点击事件
		groupClick(data) {
			this.$refs.table.reload({sortId: data.sortId})
		},
		//本地更新数据
		handleSuccess(data, mode) {
			this.$refs.table.refresh();

		},
		importFixedInfoRefresh() {
			this.$refs.table.refresh();
		},
		async handleSortSuccess() {
			var res = await this.$API.office.fixed.getFixedAssetsSortTree.get();
			if (res.code == 200) {
				this.fixedSortList = res.data;
			}
		},
		addFixedSort() {
			this.dialog.fixedSort = true
			this.$nextTick(() => {
				this.$refs.fixedSortDialog.open()
			})
		},
		fixedSortEdit(data) {
			this.dialog.fixedSort = true
			this.$nextTick(() => {
				var editNode = this.$refs.fixedSort.getNode(data.sortId);
				var editNodeParentId = editNode.level == 1 ? '0' : editNode.parent.data.sortId;
				data.parentId = editNodeParentId
				this.$refs.fixedSortDialog.open("edit").setData(data)
			})

		},
		fixedSortDel(node, data) {
			this.$confirm(`确定删除 ${data.name} 项吗？`, '提示', {
				type: 'warning'
			}).then(async () => {
				var res = await this.$API.office.fixed.deleteFixedAssetsSort.post({sortId: data.sortId});
				if (res.code == 200) {
					this.$refs.fixedSort.remove(data.sortId)
					this.$message.success("操作成功")
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}

			}).catch(() => {

			})
		},
		addFixedRecord() {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open()
			})
		},
		table_edit(row, index) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open("edit").setData(row)
			})
		},
		async setRecover(row, index){
			this.$confirm(`您确定让收回当前资产吗？`, '提示', {
				type: 'warning'
			}).then(async () => {
				const loading = this.$loading();
				var res = await this.$API.office.fixed.setRecoverFixedAssetsById.post({assetsId: row.assetsId});
				if (res.code == 200) {
					this.$refs.table.refresh()
					this.$message.success("操作成功")
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
				loading.close();
			}).catch(() => {

			})
		},
		batch_del() {
			this.$confirm(`确定删除选中的 ${this.selection.length} 项吗？`, '提示', {
				type: 'warning'
			}).then(async () => {
				const loading = this.$loading();
				var idsArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					idsArr.push(this.selection[i].assetsId);
				}
				var res = await this.$API.office.fixed.deleteFixedAssetsByIds.post({ids: idsArr});
				if (res.code == 200) {
					this.$refs.table.refresh()
					this.$message.success("删除成功")
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
				loading.close();
			}).catch(() => {

			})
		},
		async table_del(row, index) {
			const loading = this.$loading();
			var res = await this.$API.office.fixed.deleteFixedAssets.post({assetsId: row.assetsId});
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
			loading.close();
		},
		table_show(row, index) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open().setData(row)
			})
		},
		//表格选择后回调事件
		selectionChange(selection) {
			this.selection = selection;
		},
		//搜索
		upsearch() {
			this.$refs.table.upData(this.search)
		},
	}
}
</script>
<style scoped>
.custom-tree-node {
	/*display: flex;*/
	flex: 1;
	align-items: center;
	justify-content: space-between;
	font-size: 14px;
	padding-right: 24px;
	height: 100%;
}

.custom-tree-node .code {
	font-size: 12px;
	color: #999;
}

.custom-tree-node .do {
	margin-left: 10px;
	display: none;
}

.custom-tree-node:hover .code {
	display: none;
}

.custom-tree-node:hover .do {
	margin-left: 10px;
	display: inline-block;
}
</style>
