<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="createRecord">创建</el-button>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
				<sc-upload-file :apiObj="this.$API.hr.hrSalary.importHrSalaryRecord" v-model="fileList" :limit="1" accept=".xlsx" style="margin:0px 10px 0px 10px;"
								:on-success="handleSaveSuccess"
								:show-file-list="false">
					<el-button type="warning" icon="sc-icon-upload">导入</el-button>
				</sc-upload-file>
			</div>
			<div class="left-panel"></div>
			<div class="right-panel">
				<el-form-item label="人员姓名" style="padding-top: 20px;">
					<select-hr-user-dialog v-model:userId="search.userId" :mode="false"/>
				</el-form-item>
				<div class="right-panel-search">
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="recordId" @selection-change="selectionChange" stripe remoteSort remoteFilter>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="人员姓名" prop="userName" width="100"></el-table-column>
				<el-table-column label="年度" prop="year" width="150"></el-table-column>
				<el-table-column label="月份" prop="month" width="150"></el-table-column>
				<el-table-column label="应发合计" prop="sumAmount" width="150">
					<template #default="scope">
						{{ scope.row.sumAmount }}/元
					</template>
				</el-table-column>
				<el-table-column label="实扣费用" prop="realCost" width="150">
					<template #default="scope">
						{{ scope.row.careFunds }}/元
					</template>
				</el-table-column>
				<el-table-column label="实发工资" prop="realSalary" width="150" :show-overflow-tooltip="true">
					<template #default="scope">
						{{ scope.row.realSalary }}/元
					</template>
				</el-table-column>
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
	<recordDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></recordDetails>
</template>

<script>
import selectHrUserDialog from "@/views/module/selectHrUserDialog";
import scSelectFilter from '@/components/scSelectFilter'
import recordDetails from './details'
import saveDialog from './save'

export default {
	name: 'Hr Salary Manage',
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
				detailsSave: false,
			},
			filterData: [
				{
					title: "薪资年度",
					key: "salaryYear",
					multiple: false,
					options: [{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "薪资月份",
					key: "salaryYear",
					multiple: false,
					options: [{
						label: "全部",
						value: ""
					},
						{
							label: "一月",
							value: "1"
						},
						{
							label: "二月",
							value: "2"
						},
						{
							label: "三月",
							value: "3"
						},
						{
							label: "四月",
							value: "4"
						},
						{
							label: "五月",
							value: "5"
						},
						{
							label: "六月",
							value: "6"
						},
						{
							label: "七月",
							value: "7"
						},
						{
							label: "八月",
							value: "8"
						},
						{
							label: "九月",
							value: "9"
						},
						{
							label: "十月",
							value: "10"
						},
						{
							label: "十一月",
							value: "11"
						},
						{
							label: "十二月",
							value: "12"
						}]
				}
			],
			apiObj: this.$API.hr.hrSalary.getHrSalaryRecordList,
			selection: [],
			fileList:[],
			search: {
				userId: '',
				date: '',
				careType: '',
				keyword: '',
			}
		}
	},
	mounted() {
		this.getSysDicByCode();
	},
	methods: {
		async getSysDicByCode() {
			var res = await this.$API.hr.hrDic.getHrDicByCode.get({code: 'salaryYear'});
			if (res.code == 200) {
				this.filterData[0].options = this.filterData[0].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		filterChange(data) {
			this.search.date = data.date;
			this.search.getType = data.getType;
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
			var reqData = {recordId: row.recordId}
			var res = await this.$API.hr.hrCare.deleteHrCareRecord.post(reqData);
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
				var recordIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					recordIdArr.push(this.selection[i].recordId);
				}
				const loading = this.$loading();
				var res = await this.$API.hr.hrCare.deleteHrCareRecordByIds.post({ids: recordIdArr});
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
