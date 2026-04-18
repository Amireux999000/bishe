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
				</div>
				<div class="right-panel">
					<div class="right-panel-search">
						<el-input v-model="search.keyword" placeholder="名称 / 编号" clearable></el-input>
						<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
					</div>
				</div>
			</el-header>
			<el-main class="nopadding">
				<scTable ref="table" :apiObj="apiObj" row-key="contractId" stripe remoteSort>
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
					<el-table-column label="操作" fixed="right" align="right" width="100">
						<template #default="scope">
							<el-button-group>
								<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							</el-button-group>
						</template>
					</el-table-column>
				</scTable>
			</el-main>
		</el-container>
	</el-container>
	<ContractDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></ContractDetails>
</template>
<script>

import ContractDetails from "@/views/finance/contract/contractDetails";
import scSelectFilter from '@/components/scSelectFilter'
export default {
	name: 'Contract Search',
	components: {
		ContractDetails,
		scSelectFilter
	},
	data() {
		return {
			apiObj: this.$API.finance.contract.queryContract,
			selection: [],
			dialog: {
				detailsSave: false,
			},
			showGrouploading: false,
			groupFilterText: '',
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
		table_show(row, index) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open().setData(row)
			})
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
