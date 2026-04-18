<template>
	<el-container>
		<el-aside width="200px" v-loading="showGrouploading">
			<el-container>
				<el-header>
					<el-input placeholder="输入关键字进行过滤" v-model="groupFilterText" clearable></el-input>
				</el-header>
				<el-main class="nopadding">
					<el-tree ref="proSort" class="menu" node-key="sortId" :data="proSortList" :props="groupsProps" :current-node-key="''" :highlight-current="true" :expand-on-click-node="false"
							 :filter-node-method="groupFilterNode" @node-click="groupClick">
						<template #default="{node, data}">
							<span class="custom-tree-node">
								<span class="label">{{ node.label }}</span>
								<span class="code">{{ data.code }}</span>
							</span>
						</template>

					</el-tree>
				</el-main>
			</el-container>
		</el-aside>
		<el-container>
			<el-header style="height: auto;">
				<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
			</el-header>
			<el-header>
				<div class="left-panel">
					<el-button type="primary" icon="el-icon-plus" @click="addRecord">创建</el-button>
					<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
				</div>
				<div class="right-panel">
					<div class="right-panel-search">
						<el-input v-model="search.keyword" placeholder="关键字" clearable></el-input>
						<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
					</div>
				</div>
			</el-header>
			<el-main class="nopadding">
				<scTable ref="table" :apiObj="apiObj" row-key="recordId" @selection-change="selectionChange" stripe remoteSort>
					<el-table-column type="selection" width="50"></el-table-column>
					<el-table-column label="#" type="index" width="50"></el-table-column>
					<el-table-column label="项目标题" prop="proTitle" width="200" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="预算标题" prop="title" width="200" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="费用类型" prop="costTypeName" width="100"></el-table-column>
					<el-table-column label="预算金额" prop="funds" width="100">
						<template #default="scope">
							{{scope.row.funds}}/元
						</template>
					</el-table-column>
					<el-table-column label="相关附件" prop="attachId" width="300">
						<template #default="scope">
							<attach-menu :attachIds="scope.row.attachId" :roleFlag="3" :preview="true"></attach-menu>
						</template>
					</el-table-column>
					<el-table-column label="文档摘要" prop="remark" width="300" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="创建时间" prop="createTime" width="150"></el-table-column>
					<el-table-column label="创建人" prop="userName" width="100"></el-table-column>
					<el-table-column label="操作" fixed="right" align="right" width="170">
						<template #default="scope">
							<el-button-group>
								<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
								<el-button text type="primary" size="small" @click="edit_table(scope.row, scope.$index)">编辑</el-button>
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
	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSuccess" @closed="dialog.save=false"></save-dialog>
	<recordDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></recordDetails>
</template>
<script>
import AttachMenu from '@/views/module/attachMenu'
import saveDialog from "./save";
import recordDetails from './details'
import scSelectFilter from '@/components/scSelectFilter'
export default {
	name: 'Project File Manage',
	components: {
		saveDialog,
		recordDetails,
		AttachMenu,
		scSelectFilter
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
					title: "项目名称",
					key: "proId",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				}],
			apiObj: this.$API.project.proBudget.getProBudgetListByProId,
			selection: [],
			dialog: {
				proSort: false,
				save: false,
				detailsSave: false,
			},
			showGrouploading: false,
			groupFilterText: '',
			proSortList: [],
			groupsProps: {
				label: "name",
				value: "sortId"
			},
			search: {
				date:"",
				proId:"",
				sortId:"",
				keyword: null
			}
		}
	},
	watch: {
		groupFilterText(val) {
			this.$refs.proSort.filter(val);
		}
	},
	mounted() {
		this.getProSortTree()
		this.getProRecordForFilter();
	},
	methods: {
		async getProRecordForFilter()
		{
			var res = await this.$API.project.proRecord.getProRecordForFilter.get({sortId:this.sortId});
			if (res.code == 200) {
				this.filterData[1].options=res.data;
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.proId = data.proId;
			this.$refs.table.upData(this.search)
		},
		//加载树数据
		async getProSortTree() {
			this.showGrouploading = true;
			var res = await this.$API.project.proSort.getProSortTree.get();
			this.showGrouploading = false;
			this.proSortList = res.data;
		},
		//树过滤
		groupFilterNode(value, data) {
			if (!value) return true;
			return data.name.indexOf(value) !== -1;
		},
		//树点击事件
		groupClick(data) {
			this.sortId = data.sortId;
			this.search.sortId = data.sortId;
			this.$refs.table.upData(this.search);
			this.getProRecordForFilter();
		},
		//本地更新数据
		handleSuccess(data, mode) {
			this.$refs.table.refresh();
		},
		addRecord() {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open();
			})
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
					idsArr.push(this.selection[i].recordId);
				}
				var res = await this.$API.project.proBudget.deleteProBudgetByIds.post({ids: idsArr});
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
			var res = await this.$API.project.proBudget.deleteProBudget.post({recordId: row.recordId});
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

</style>
