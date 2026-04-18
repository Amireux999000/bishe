<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
			</div>
			<div class="right-panel">
				<el-form-item label="参考人" style="padding-top: 20px;">
					<select-user-dialog v-model:accountId="search.accountId" :mode="false"/>
				</el-form-item>
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="标题 / 摘要"></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="recordId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="考试标题" prop="examTestTitle" width="400" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="参考人" prop="testUserName" width="100" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="考试时间" prop="beginTime" width="150"></el-table-column>
				<el-table-column label="交卷时间" prop="endTime" width="150"></el-table-column>
				<el-table-column label="合格线" prop="passMark" width="100">
					<template #default="scope">
						{{scope.row.passMark}}/分
					</template>
				</el-table-column>
				<el-table-column label="当前成绩" prop="grade" width="100">
					<template #default="scope">
						<el-tag type="success" v-if="scope.row.grade>=scope.row.passMark" effect="dark">{{scope.row.grade}}</el-tag>
						<el-tag type="danger" v-else effect="dark">{{scope.row.grade}}</el-tag>/分
					</template>
				</el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="170">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)">阅卷</el-button>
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
</template>

<script>
import selectUserDialog from "@/views/module/selectUserDialog";
import scSelectFilter from '@/components/scSelectFilter'
import saveDialog from './save'
export default {
	name: 'Exam Check',
	components: {
		scSelectFilter,
		selectUserDialog,
		saveDialog
	},
	data() {
		return {
			dialog: {
				save: false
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
					title: "考试名称",
					key: "examTestId",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				}],
			apiObj: this.$API.office.exam.getExamGradeList,
			search: {
				date:'',
				examTestId:'',
				accountId:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getExamTestListForSelect();
	},
	methods: {
		async getExamTestListForSelect()
		{
			var res = await this.$API.office.exam.getExamTestListForSelect.get();
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//编辑
		table_edit(row) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open().setData(row)
			})
		},
		//删除
		async table_del(row) {
			var reqData = {recordId: row.recordId}
			var res = await this.$API.office.exam.deleteExamGrade.post(reqData);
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
		filterChange(data){
			this.search.date = data.date;
			this.search.examTestId = data.examTestId;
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
