<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="createProject">立项</el-button>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
			</div>
			<div class="left-panel"> </div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="名称 / 编号" clearable></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="projectId" @selection-change="selectionChange" stripe remoteSort remoteFilter>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="项目编号" prop="projectCode" width="150"></el-table-column>
				<el-table-column label="项目名称" prop="title" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="项目负责人" prop="chargeUserName" width="100"></el-table-column>
				<el-table-column label="项目类型" prop="projectTypeName" width="100"></el-table-column>
				<el-table-column label="开始时间" prop="beginTime" width="150"></el-table-column>
				<el-table-column label="结束时间" prop="endTime" width="100"></el-table-column>
				<el-table-column label="资金来源" prop="cashFrom" width="100"></el-table-column>
				<el-table-column label="预算科目" prop="budgetAccountName" width="100"></el-table-column>
				<el-table-column label="立项人" prop="createUserName" width="100"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="170">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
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
	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSaveSuccess" @closed="dialog.save=false"></save-dialog>
	<project-details v-if="dialog.detailsSave" ref="projectDialog" @closed="dialog.detailsSave=false"></project-details>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import projectDetails from './details'
import saveDialog from './save'
export default {
	name: 'Budget Project Manage',
	components: {
		saveDialog,
		scSelectFilter,
		projectDetails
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
					title: "所属账套",
					key: "budgetAccount",
					multiple: false,
					options: [{
						label: "全部",
						value: ""
					}],
				}
			],

			apiObj: this.$API.finance.budget.getBudgetProjectList,
			selection: [],
			search: {
				date:'',
				projectType:'',
				budgetAccount:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getSysDicByCode();
		this.getBudgetAccountForSelect();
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
		async getBudgetAccountForSelect(){
			var res = await this.$API.finance.budget.getBudgetAccountForSelect.get();
			if (res.code == 200) {
				this.filterData[2].options=this.filterData[2].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.projectType = data.projectType;
			this.search.budgetAccount = data.budgetAccount;
			this.$refs.table.upData(this.search)
		},
		//添加
		createProject() {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open()
			})
		},
		//编辑
		table_edit(row) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open('edit').setData(row)
			})
		},
		//查看
		table_show(row) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.projectDialog.open().setData(row);
			})
		},
		//删除
		async table_del(row) {
			var reqData = {projectId: row.projectId}
			var res = await this.$API.finance.budget.deleteBudgetProject.post(reqData);
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success("删除成功")
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//批量删除
		async batch_del() {
			await this.$confirm(`确定删除选中的 ${this.selection.length} 项吗？`, '提示', {
				type: 'warning'
			}).then(async () => {
				var projectIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					projectIdArr.push(this.selection[i].projectId);
				}
				const loading = this.$loading();
				var res = await this.$API.finance.budget.deleteBudgetProjectByIds.post({ids:projectIdArr});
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
		//表格选择后回调事件
		selectionChange(selection) {
			this.selection = selection;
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
