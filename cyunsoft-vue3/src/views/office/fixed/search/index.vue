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

				</div>
				<div class="right-panel">
					<el-form-item label="使用部门" style="padding-top: 20px;">
						<select-dept-dialog v-model:deptId="search.ownDept" :mode="false"/>
					</el-form-item>
					<div class="right-panel-search">
						<el-input v-model="search.keyword" placeholder="名称 / 编号" clearable></el-input>
						<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
					</div>
				</div>
			</el-header>
			<el-main class="nopadding">
				<scTable ref="table" :apiObj="apiObj" row-key="assetsId" stripe remoteSort>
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
					<el-table-column label="操作" fixed="right" align="right" width="120">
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
	<fixed-details v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></fixed-details>
</template>
<script>
import selectDeptDialog from "@/views/module/selectDeptDialog";
import FixedDetails from "@/views/office/fixed/fixedDetails";
import scSelectFilter from '@/components/scSelectFilter'
export default {
	name: 'Fixed For Search',
	components: {
		FixedDetails,
		scSelectFilter,
		selectDeptDialog
	},
	data() {
		return {
			apiObj: this.$API.office.fixed.queryFixedAssetsList,
			filterData: [
				{
					title: "资产状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					},{
						value: '0',
						label: '空闲中'
					},{
						value: '1',
						label: '使用中'
					},{
						value: '2',
						label: '维修中'
					},{
						value: '3',
						label: '已报废'
					}],
				}
			],
			dialog: {
				fixedSort: false,
				save: false,
			},
			showGrouploading: false,
			groupFilterText: '',
			fixedSortList:[],
			groupsProps: {
				label: "sortName",
				value: "sortId"
			},
			search: {
				ownDept:'',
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
		filterChange(data){
			this.search.status = data.status;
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
