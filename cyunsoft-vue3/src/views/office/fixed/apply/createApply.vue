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
								<el-button text type="primary" size="small" @click="setApply(scope.row, scope.$index)">申请</el-button>
								<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							</el-button-group>
						</template>
					</el-table-column>
				</scTable>
			</el-main>
		</el-container>
	</el-container>
	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSuccess" @closed="dialog.save=false"></save-dialog>
	<fixed-details v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></fixed-details>
</template>
<script>

import saveDialog from "./save";
import FixedDetails from "@/views/office/fixed/fixedDetails";

export default {
	name: 'Fixed Apply',
	components: {
		FixedDetails,
		saveDialog
	},
	data() {
		return {
			apiObj: this.$API.office.fixed.getApplyFixedAssetsList,
			selection: [],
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
		setApply(row, index) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open().setData(row)
			})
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
