<template>
	<el-container>
		<el-aside width="200px" v-loading="showGrouploading">
			<el-container>
				<el-header>
					<el-input placeholder="输入关键字进行过滤" v-model="groupFilterText" clearable></el-input>
				</el-header>
				<el-main class="nopadding">
					<el-tree ref="sortDialog" class="menu" node-key="sortId" :data="sortDialogList" :props="groupsProps" :current-node-key="''" :highlight-current="true" :expand-on-click-node="false"
							 :filter-node-method="groupFilterNode" @node-click="groupClick">
						<template #default="{node, data}">
							<span class="custom-tree-node">
								<span class="label">{{ node.label }}</span>
								<span class="code">{{ data.code }}</span>
								<span class="do">
									<el-button-group>
										<el-button icon="el-icon-edit" size="small" @click.stop="sortDialogEdit(data)"></el-button>
										<el-button icon="el-icon-delete" size="small" @click.stop="sortDialogDel(node, data)"></el-button>
									</el-button-group>
								</span>
							</span>
						</template>

					</el-tree>
				</el-main>
				<el-footer style="height:51px;">
					<el-button type="primary" size="small" icon="el-icon-plus" style="width: 100%;" @click="addSort">添加分类</el-button>
				</el-footer>
			</el-container>
		</el-aside>
		<el-container>
			<el-header style="height: auto;">
				<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
			</el-header>
			<el-header>
				<div class="left-panel">
					<el-button type="primary" icon="el-icon-plus" @click="addTemplate">创建</el-button>
					<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
				</div>
				<div class="right-panel">
					<div class="right-panel-search">
						<el-input v-model="search.keyword" placeholder="报表名称" clearable></el-input>
						<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
					</div>
				</div>
			</el-header>
			<el-main class="nopadding">
				<scTable ref="table" :apiObj="apiObj" row-key="manageId" @selection-change="selectionChange" stripe remoteSort>
					<el-table-column type="selection" width="50"></el-table-column>
					<el-table-column label="#" type="index" width="50"></el-table-column>
					<el-table-column label="报表名称" prop="title" width="200" sortable='custom' :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="分类名称" prop="sortName" width="150"></el-table-column>
					<el-table-column label="开启时间" prop="beginTime" width="150"></el-table-column>
					<el-table-column label="截止日期" prop="endTime" width="150"></el-table-column>
					<el-table-column label="当前状态" prop="status" width="100">
						<template #default="scope">
							<el-tag type="danger" size="small" v-if="scope.row.status==='0'">停用</el-tag>
							<el-tag type="success" size="small" v-else-if="scope.row.status==='1'">启用</el-tag>
							<el-tag type="info" size="small" v-else>未知</el-tag>
						</template>
					</el-table-column>
					<el-table-column label="备注说明" prop="remark" width="300" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="操作" fixed="right" align="right" width="250">
						<template #default="scope">
							<el-button-group>
								<el-button text type="primary" size="small" @click="edit_template(scope.row, scope.$index)">模版</el-button>
								<el-button text type="primary" size="small" @click="edit_table(scope.row, scope.$index)">编辑</el-button>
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
	<sortDialog v-if="dialog.sortDialog" ref="sortDialogDialog" @success="handleSortSuccess" @closed="dialog.sortDialog=false"></sortDialog>

	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSuccess" @closed="dialog.save=false"></save-dialog>
	<recordDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></recordDetails>
	<excelTemplate v-if="dialog.excelSave" ref="templateDialog" @closed="dialog.excelSave=false"></excelTemplate>
</template>
<script>

import sortDialog from "./sortDialog";
import saveDialog from "./save";
import scSelectFilter from '@/components/scSelectFilter'
import recordDetails from './details'
import excelTemplate from './excelTemplate'
export default {
	name: 'Excel Sort Setting',
	components: {
		sortDialog,
		saveDialog,
		scSelectFilter,
		recordDetails,
		excelTemplate
	},
	data() {
		return {
			filterData: [
				{
					title: "日期范围",
					key: "date",
					multiple: false,
					options: [
						{
							label: "全部",
							value: ""
						},
						{
							label: "今日",
							value: "1"
						},
						{
							label: "昨日",
							value: "2"
						},
						{
							label: "一周内",
							value: "3"
						},
						{
							label: "一月内",
							value: "4"
						},
						{
							label: "一月前",
							value: "5"
						}
					]
				},
				{
					title: "当前状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					},{
						value: '0',
						label: '停用'
					},{
						value: '1',
						label: '启用'
					}],
				}
			],
			apiObj: this.$API.bi.excel.getBiExcelManageList,
			selection: [],
			dialog: {
				sortDialog: false,
				save: false,
				detailsSave:false,
				excelSave:false
			},
			showGrouploading: false,
			groupFilterText: '',
			fileList:[],
			sortDialogList: [],
			groupsProps: {
				label: "name",
				value: "sortId"
			},
			search: {
				date:'',
				status:'',
				keyword: null
			}
		}
	},
	watch: {
		groupFilterText(val) {
			this.$refs.sortDialog.filter(val);
		}
	},
	mounted() {
		this.getBiExcelSortTree()
	},
	methods: {
		filterChange(data){
			this.search.date = data.date;
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
		},
		//加载树数据
		async getBiExcelSortTree() {
			this.showGrouploading = true;
			var res = await this.$API.bi.excel.getBiExcelSortTree.get();
			this.showGrouploading = false;
			this.sortDialogList = res.data;
		},
		//树过滤
		groupFilterNode(value, data) {
			if (!value) return true;
			return data.sortName.indexOf(value) !== -1;
		},
		//树点击事件
		groupClick(data) {
			this.$refs.table.reload({
				sortId: data.sortId
			})
		},
		//本地更新数据
		handleSuccess(data, mode) {
			this.$refs.table.refresh();

		},
		async handleSortSuccess() {
			var res = await this.$API.bi.excel.getBiExcelSortTree.get();
			if (res.code == 200) {
				this.sortDialogList = res.data;
			}
		},
		addSort() {
			this.dialog.sortDialog = true
			this.$nextTick(() => {
				this.$refs.sortDialogDialog.open()
			})
		},
		sortDialogEdit(data) {
			this.dialog.sortDialog = true
			this.$nextTick(() => {
				var editNode = this.$refs.sortDialog.getNode(data.sortId);
				var editNodeParentId = editNode.level == 1 ? '0' : editNode.parent.data.sortId;
				data.parentId = editNodeParentId
				this.$refs.sortDialogDialog.open("edit").setData(data)
			})

		},
		sortDialogDel(node, data) {
			this.$confirm(`确定删除 ${data.name} 项吗？`, '提示', {
				type: 'warning'
			}).then(async () => {
				var res = await this.$API.bi.excel.deleteBiExcelSort.post({sortId: data.sortId});
				if (res.code == 200) {
					this.$refs.sortDialog.remove(data.sortId)
					this.$message.success("操作成功")
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}

			}).catch(() => {

			})
		},
		addTemplate() {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open()
			})
		},
		edit_template(row,index)
		{
			window.open("/#/bi/excel/setting/excelTemplate?manageId="+row.manageId+"&ddtab=true")
		},
		edit_table(row, index) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open("edit").setData(row)
			})
		},
		batch_del() {
			this.$confirm(`确定删除选中的 ${this.selection.length} 项吗？`, '提示', {
				type: 'warning'
			}).then(async () => {
				const loading = this.$loading();
				var idsArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					idsArr.push(this.selection[i].manageId);
				}
				var res = await this.$API.bi.excel.deleteBiExcelManageByIds.post({ids: idsArr});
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
			var res = await this.$API.bi.excel.deleteBiExcelManage.post({manageId: row.manageId});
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
	display: flex;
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
