<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="sendApply">申请</el-button>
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
				<el-table-column label="预算调整标题" prop="title" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="项目名称" prop="pTitle" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="调整方式" prop="adjustType" width="100">
					<template #default="scope">
						<el-button type="primary" size="small" v-if="scope.row.adjustType==='1'">削减</el-button>
						<el-button type="danger" size="small" v-else-if="scope.row.adjustType==='2'">增加</el-button>
					</template>
				</el-table-column>
				<el-table-column label="原本预算金额" prop="oldTotalCost" width="100">
					<template #default="scope">
						{{scope.row.oldTotalCost}}/万元
					</template>
				</el-table-column>
				<el-table-column label="调整金额" prop="newTotalCost" width="100">
					<template #default="scope">
						{{scope.row.newTotalCost}}/万元
					</template>
				</el-table-column>
				<el-table-column label="审批状态" prop="status" width="100">
					<template #default="scope">
						<el-tag type="warning" effect="dark" v-if="scope.row.status=='0'">审批中</el-tag>
						<el-tag type="success" effect="dark" v-if="scope.row.status=='1'">通过</el-tag>
						<el-tag type="info" effect="dark" v-if="scope.row.status=='2'">未通过</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="项目负责人" prop="chargeUserName" width="100"></el-table-column>
				<el-table-column label="审批人" prop="approvalUserName" width="100"></el-table-column>
				<el-table-column label="备注" prop="remark" width="300" :show-overflow-tooltip="true"></el-table-column>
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
	name: 'Budget Adjustment Manage',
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
					title: "项目类型",
					key: "projectType",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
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
			apiObj: this.$API.finance.budget.getAdjustmentApplyList,
			search: {
				date:'',
				projectId:'',
				projectType:'',
				status:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getSysDicByCode();
		this.getAllParentBudgetProject();
	},
	methods: {
		async getSysDicByCode()
		{
			var res = await this.$API.system.sysDic.getSysDicByCode.get({code:'budgetProType'});
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async getAllParentBudgetProject()
		{
			var res = await this.$API.finance.budget.getAllParentBudgetProject.get();
			if (res.code == 200) {
				this.filterData[2].options=this.filterData[2].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.projectId = data.projectId;
			this.search.projectType = data.projectType;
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
			var res = await this.$API.finance.budget.deleteBudgetAdjustment.post({recordId: row.recordId});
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
