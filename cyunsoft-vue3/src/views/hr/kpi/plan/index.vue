<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="createRecord">创建</el-button>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
			</div>
			<div class="left-panel"> </div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="标题" clearable></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="planId" @selection-change="selectionChange" stripe remoteSort remoteFilter>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="计划标题" prop="title" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="考核指标" prop="itemTitle" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="考核规则" prop="kpiRuleTypeName" width="150"></el-table-column>
				<el-table-column label="当前状态" prop="status" width="100">
					<template #default="scope">
						<el-tag type="danger" size="small" v-if="scope.row.status==='0'">未生效</el-tag>
						<el-tag type="success" size="small" v-else-if="scope.row.status==1">生效中</el-tag>
						<el-tag type="info" size="small" v-else>已终止</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="开始日期" prop="beginTime" width="150"></el-table-column>
				<el-table-column label="截止日期" prop="endTime" width="150"></el-table-column>
				<el-table-column label="创建时间" prop="createTime" width="150" ></el-table-column>
				<el-table-column label="创建人" prop="createUserName" width="100"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="220">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							<el-button text type="primary" size="small" @click="uploadEffect(scope.row, scope.$index)" v-if="scope.row.status=='0'">生效</el-button>
							<el-button text type="primary" size="small" @click="stopHrKpiPlan(scope.row, scope.$index)" v-if="scope.row.status=='1'">终止</el-button>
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
	<recordDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></recordDetails>
</template>

<script>
import selectHrUserDialog from "@/views/module/selectHrUserDialog";
import scSelectFilter from '@/components/scSelectFilter'
import recordDetails from './details'
import saveDialog from './save'
export default {
	name: 'Hr Plan Manage',
	components: {
		saveDialog,
		scSelectFilter,
		recordDetails,
		selectHrUserDialog
	},
	data() {
		return {
			dialog: {
				save: false,
				detailsSave:false,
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
					title: "考核规则",
					key: "kpiRule",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "计划状态",
					key: "status",
					multiple: false,
					options: [
						{
							label: "全部",
							value: ""
						},
						{
							label: "未生效",
							value: "0"
						},
						{
							label: "生效中",
							value: "1"
						},
						{
							label: "已终止",
							value: "2"
						},
					]
				},
			],

			apiObj: this.$API.hr.hrKpiPlan.getMyHrKpiPlanList,
			selection: [],
			search: {
				kpiRule:'',
				date:'',
				status:'',
				keyword:'',
			}
		}
	},
	mounted() {
		this.getSysDicByCode();
	},
	methods: {
		async getSysDicByCode()
		{
			var res = await this.$API.hr.hrDic.getHrDicByCode.get({code:'kpiRuleType'});
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.kpiRule = data.kpiRule;
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
		},
		//添加
		createRecord() {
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
				this.$refs.detailsDialog.open('setting').setData(row)
			})
		},
		//删除
		async table_del(row) {
			var reqData = {planId: row.planId}
			var res = await this.$API.hr.hrKpiPlan.deleteHrKpiPlan.post(reqData);
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success("删除成功")
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async uploadEffect(row){
			var reqData = {planId: row.planId}
			var res = await this.$API.hr.hrKpiPlan.updatePlanEffect.post(reqData);
			if (res.code == 200) {
				this.$refs.table.refresh()
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async stopHrKpiPlan(row){
			var reqData = {planId: row.planId,status:"2"}
			var res = await this.$API.hr.hrKpiPlan.updateHrKpiPlan.post(reqData);
			if (res.code == 200) {
				this.$refs.table.refresh()
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//批量删除
		async batch_del() {
			await this.$confirm(`确定删除选中的 ${this.selection.length} 项吗？`, '提示', {
				type: 'warning'
			}).then(async () => {
				var planIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					planIdArr.push(this.selection[i].planId);
				}
				const loading = this.$loading();
				var res = await this.$API.hr.hrKpiPlan.deleteHrKpiPlanByIds.post({ids:planIdArr});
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
