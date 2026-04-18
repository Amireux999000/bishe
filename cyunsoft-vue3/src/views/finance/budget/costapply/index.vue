<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="sendApply">上报</el-button>
			</div>
			<div class="left-panel"> </div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="标题 / 项目名称" clearable></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="recordId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="项目名称" prop="title" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="预算申请标题" prop="pTitle" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="剩余预算" prop="pTotalCost" width="100">
					<template #default="scope">
						{{scope.row.pTotalCost}}/万元
					</template>
				</el-table-column>
				<el-table-column label="申请金额" prop="cTotalCost" width="100">
					<template #default="scope">
						{{scope.row.cTotalCost}}/万元
					</template>
				</el-table-column>
				<el-table-column label="预算科目" prop="budgetAccountName" width="100"></el-table-column>
				<el-table-column label="审批状态" prop="status" width="100">
					<template #default="scope">
						<el-tag type="warning" effect="dark" v-if="scope.row.status=='0'">审批中</el-tag>
						<el-tag type="success" effect="dark" v-if="scope.row.status=='1'">通过</el-tag>
						<el-tag type="info" effect="dark" v-if="scope.row.status=='2'">未通过</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="审批人" prop="applyUserName" width="100"></el-table-column>
				<el-table-column label="支出日期" prop="payTime" width="100">
				</el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="170">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)" v-if="scope.row.status=='0'">编辑</el-button>
							<el-popconfirm title="确定删除吗？" @confirm="table_del(scope.row, scope.$index)" v-if="scope.row.status=='0'">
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
	<applyDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></applyDetails>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import saveDialog from './save'
import applyDetails from './details'
export default {
	name: 'Budget Cost Apply Manage',
	components: {
		saveDialog,
		scSelectFilter,
		applyDetails
	},
	data() {
		return {
			dialog: {
				save: false,
				detailsSave:false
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
					title: "所属项目",
					key: "projectId",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					}],
				},
				{
					title: "审批状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					},{
						value: '0',
						label: '审批中'
					},{
						value: '1',
						label: '通过'
					},{
						value: '2',
						label: '未通过'
					}],
				}
			],
			apiObj: this.$API.finance.budget.getBudgetCostApplyList,
			search: {
				date:'',
				projectId:'',
				status:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getAllParentBudgetProject();
	},
	methods: {
		async getAllParentBudgetProject()
		{
			var res = await this.$API.finance.budget.getAllParentBudgetProject.get();
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.projectId = data.projectId;
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
		},
		//添加
		sendApply() {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open()
			})
		},
		table_show(row) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open().setData(row)
			})
		},
		table_edit(row) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open('edit').setData(row)
			})
		},
		//删除
		async table_del(row) {
			var res = await this.$API.finance.budget.deleteBudgetCostApply.post({recordId: row.recordId});
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success("删除成功")
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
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
