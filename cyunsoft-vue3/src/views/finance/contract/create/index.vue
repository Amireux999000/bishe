<template>
	<el-container>
		<el-aside width="200px" v-loading="showGrouploading">
			<el-container>
				<el-header>
					<el-input placeholder="输入关键字进行过滤" v-model="groupFilterText" clearable></el-input>
				</el-header>
				<el-main class="nopadding">
					<el-tree ref="contractSort" class="menu" node-key="sortId" :data="contractSortList" :props="groupsProps" :current-node-key="''" :highlight-current="true" :expand-on-click-node="false"
							 :filter-node-method="groupFilterNode" @node-click="groupClick">
						<template #default="{node, data}">
							<span class="custom-tree-node">
								<span class="label">{{ node.label }}</span>
								<span class="code">{{ data.code }}</span>
								<span class="do">
									<el-button-group>
										<el-button icon="el-icon-edit" size="small" @click.stop="contractSortEdit(data)"></el-button>
										<el-button icon="el-icon-delete" size="small" @click.stop="contractSortDel(node, data)"></el-button>
									</el-button-group>
								</span>
							</span>
						</template>

					</el-tree>
				</el-main>
				<el-footer style="height:51px;">
					<el-button type="primary" size="small" icon="el-icon-plus" style="width: 100%;" @click="addContractSort">添加分类</el-button>
				</el-footer>
			</el-container>
		</el-aside>
		<el-container>
			<el-header style="height: auto;">
				<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
			</el-header>
			<el-header>
				<div class="left-panel">
					<el-button type="primary" icon="el-icon-plus" @click="addContractRecord">创建</el-button>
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
				<scTable ref="table" :apiObj="apiObj" row-key="contractId" @selection-change="selectionChange" stripe remoteSort>
					<el-table-column type="selection" width="50"></el-table-column>
					<el-table-column label="#" type="index" width="50"></el-table-column>
					<el-table-column label="合同编号" prop="contractCode" width="100" sortable='custom'></el-table-column>
					<el-table-column label="合同名称" prop="title" width="200" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="签订方" prop="customerName" width="200" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="合同类型" prop="contractTypeName" width="100" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="合同期限" prop="startTime " width="200">
						<template #default="scope">
							{{scope.row.startTime}}至{{scope.row.endTime}}
						</template>
					</el-table-column>
					<el-table-column label="合同总额" prop="total" width="100">
						<template #default="scope">
							{{scope.row.total}}/元
						</template>
					</el-table-column>
					<el-table-column label="已收款" prop="realTotal" width="100">
						<template #default="scope">
							{{scope.row.realTotal}}/元
						</template>
					</el-table-column>
					<el-table-column label="签定时间" prop="signTime" width="100"></el-table-column>
					<el-table-column label="操作" fixed="right" align="right" width="170">
						<template #default="scope">
							<el-button-group>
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
	<contractSort v-if="dialog.contractSort" ref="contractSortDialog" @success="handleSortSuccess" @closed="dialog.contractSort=false"></contractSort>
	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSuccess" @closed="dialog.save=false"></save-dialog>
	<ContractDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></ContractDetails>
</template>
<script>

import saveDialog from "./save";
import contractSort from "./contractSort";
import ContractDetails from "@/views/finance/contract/contractDetails";
import scSelectFilter from '@/components/scSelectFilter'
export default {
	name: 'Contract Create',
	components: {
		ContractDetails,
		contractSort,
		saveDialog,
		scSelectFilter
	},
	data() {
		return {
			apiObj: this.$API.finance.contract.getContractManageList,
			selection: [],
			dialog: {
				contractSort: false,
				save: false,
			},
			sortId:'',
			showGrouploading: false,
			groupFilterText: '',
			fileList:[],
			contractSortList: [],
			groupsProps: {
				label: "sortName",
				value: "sortId"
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
					title: "合同类型",
					key: "contractType",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
			],
			search: {
				sortId:'',
				date:'',
				contractType:'',
				keyword: null
			}
		}
	},
	watch: {
		groupFilterText(val) {
			this.$refs.contractSort.filter(val);
		}
	},
	mounted() {
		this.getContractSortTree();
		this.getSysDicByCode();
	},
	methods: {
		async getSysDicByCode()
		{
			var res = await this.$API.system.sysDic.getSysDicByCode.get({code:'contractType'});
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		filterChange(data){
			this.search.sortId = data.sortId
			this.search.date = data.date;
			this.search.contractType = data.contractType
			this.$refs.table.upData(this.search)
		},
		//加载树数据
		async getContractSortTree() {
			this.showGrouploading = true;
			var res = await this.$API.finance.contract.getContractSortTree.get();
			this.showGrouploading = false;
			this.contractSortList = res.data;
		},
		//树过滤
		groupFilterNode(value, data) {
			if (!value) return true;
			return data.sortName.indexOf(value) !== -1;
		},
		//树点击事件
		groupClick(data) {
			this.sortId=data.sortId;
			this.search.sortId = data.sortId
			this.$refs.table.upData(this.search)
		},
		//本地更新数据
		handleSuccess() {
			this.$refs.table.refresh();

		},
		async handleSortSuccess() {
			var res = await this.$API.finance.contract.getContractSortTree.get();
			if (res.code == 200) {
				this.contractSortList = res.data;
			}
		},
		addContractSort() {
			this.dialog.contractSort = true
			this.$nextTick(() => {
				this.$refs.contractSortDialog.open()
			})
		},
		contractSortEdit(data) {
			this.dialog.contractSort = true
			this.$nextTick(() => {
				var editNode = this.$refs.contractSort.getNode(data.sortId);
				var editNodeParentId = editNode.level == 1 ? '0' : editNode.parent.data.sortId;
				data.parentId = editNodeParentId
				this.$refs.contractSortDialog.open("edit").setData(data)
			})

		},
		contractSortDel(node, data) {
			this.$confirm(`确定删除 ${data.name} 项吗？`, '提示', {
				type: 'warning'
			}).then(async () => {
				var res = await this.$API.finance.contract.deleteContractSort.post({sortId: data.sortId});
				if (res.code == 200) {
					this.$refs.contractSort.remove(data.sortId)
					this.$message.success("操作成功")
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}

			}).catch(() => {

			})
		},
		addContractRecord() {
			if(this.sortId=='')
			{
				this.$alert("请选择左侧的合同分类", "提示", {type: 'error'})
			}else
			{
				this.dialog.save = true
				this.$nextTick(() => {
					this.$refs.saveDialog.open("add").setData({sortId:this.sortId})
				})
			}

		},
		table_edit(row, index) {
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
					idsArr.push(this.selection[i].contractId);
				}
				var res = await this.$API.finance.contract.deleteContractByIds.post({ids: idsArr});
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
			var res = await this.$API.finance.contract.deleteContract.post({contractId: row.contractId});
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
