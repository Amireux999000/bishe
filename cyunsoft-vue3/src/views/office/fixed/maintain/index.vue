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
					<el-button type="primary" icon="el-icon-plus" @click="addFixedAssetsRepair">创建</el-button>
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
				<scTable ref="table" :apiObj="apiObj" row-key="repairId" @selection-change="selectionChange"  stripe remoteSort>
					<el-table-column type="selection" width="50"></el-table-column>
					<el-table-column label="#" type="index" width="50"></el-table-column>
					<el-table-column label="资产编号" prop="assetsCode" width="100" sortable='custom'></el-table-column>
					<el-table-column label="资产名称" prop="assetsName" width="200" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="维修状态" prop="status" width="100">
						<template #default="scope">
							<el-switch v-model="scope.row.status" @change="changeSwitch($event, scope.row)" :loading="scope.row.$switch_status" active-value="1" inactive-value="0"></el-switch>
						</template>
					</el-table-column>
					<el-table-column label="使用部门" prop="ownDeptName" width="100" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="报修人" prop="applicantUserName" width="100" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="问题描述" prop="problemDescription" width="300" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="维修人" prop="fixedUserName" width="100"></el-table-column>
					<el-table-column label="维修时间" prop="fixedTime" width="150"></el-table-column>
					<el-table-column label="维修情况" prop="details" width="300" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="备注" prop="remark" width="300" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="操作" fixed="right" align="right" width="170">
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
	</el-container>
	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSuccess" @closed="dialog.save=false"></save-dialog>
</template>
<script>

import saveDialog from "./save";
import scSelectFilter from '@/components/scSelectFilter'
export default {
	name: 'Fixed Apply',
	components: {
		scSelectFilter,
		saveDialog
	},
	data() {
		return {
			apiObj: this.$API.office.fixed.getFixedAssetsRepairList,
			selection: [],
			dialog: {
				fixedSort: false,
				save: false,
			},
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
					title: "维修状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					},{
						value: '0',
						label: '待维修'
					},{
						value: '1',
						label: '已维修'
					}],
				}
			],
			showGrouploading: false,
			groupFilterText: '',
			fixedSortList:[],
			groupsProps: {
				label: "sortName",
				value: "sortId"
			},
			search: {
				sortId:'',
				status:'',
				date:'',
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
	methods: {//表格选择后回调事件
		selectionChange(selection) {
			this.selection = selection;
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
		},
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
			this.search.sortId = data.sortId;
			this.$refs.table.upData(this.search)
		},
		//本地更新数据
		handleSuccess(data, mode) {
			this.$refs.table.refresh();
		},
		table_edit(row, index) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open("edit").setData(row)
			})
		},
		addFixedAssetsRepair()
		{
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open()
			})
		},
		async changeSwitch(val, row)
		{
			row.status = row.status == '1' ? '0' : '1'
			row.$switch_status = true;
			delete row.$switch_status;
			row.status = val;
			var res = await this.$API.office.fixed.updateFixedAssetsRepair.post({repairId: row.repairId, status: row.status});
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//批量删除
		async batch_del() {
			await this.$confirm(`确定删除选中的 ${this.selection.length} 项吗？`, '提示', {
				type: 'warning'
			}).then(async() => {
				var repairIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					repairIdArr.push(this.selection[i].repairId);
				}
				const loading = this.$loading();
				var res = await this.$API.office.fixed.deleteFixedAssetsRepairByIds.post({ids: repairIdArr});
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
		async table_del(row,index)
		{
			var res = await this.$API.office.fixed.deleteFixedAssetsRepair.post({repairId: row.repairId});
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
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
