<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="sendEvent">创建</el-button>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
			</div>
			<div class="right-panel">
				<el-form-item label="牵头人" style="padding-top: 20px;">
					<select-user-dialog v-model:accountId="search.handedUser" :mode="false"/>
				</el-form-item>
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="标题 / 摘要"></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="supervisionId" @selection-change="selectionChange" stripe remoteSort remoteFilter>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="督查督办标题" prop="title" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="事件类型" prop="typeName" width="150" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="督查领导" prop="leadUserName" width="100"></el-table-column>
				<el-table-column label="状态" prop="status" width="100">
					<template #default="scope">
						<el-tag v-if="scope.row.status=='0'">进行中</el-tag>
						<el-tag v-if="scope.row.status=='1'" type="warning">延期中</el-tag>
						<el-tag v-if="scope.row.status=='2'" type="success">已完成</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="牵头人" prop="handedUserName" width="100"></el-table-column>
				<el-table-column label="开始时间" prop="beginTime" width="150"></el-table-column>
				<el-table-column label="结束时间" prop="endTime" width="150"></el-table-column>
				<el-table-column label="完成时间" prop="finishTime" width="150"></el-table-column>
				<el-table-column label="任务摘要" prop="subheading" width="200" :show-overflow-tooltip="true">
				</el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="250">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)">编辑</el-button>
							<el-button text type="primary" size="small" @click="setProcess(scope.row, scope.$index)">分配</el-button>
							<el-button text type="primary" size="small" @click="setFinishStatus(scope.row, scope.$index)">完成</el-button>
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
	<finishDialog v-if="dialog.finish" ref="finishDialog" @success="handleSaveSuccess" @closed="dialog.finish=false"></finishDialog>
	<recordDetails v-if="dialog.detailsSave" ref="recordDialog" @closed="dialog.detailsSave=false"></recordDetails>
	<processDialog v-if="dialog.processSave" ref="processDialog" @closed="dialog.processSave=false"></processDialog>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import selectUserDialog from "@/views/module/selectUserDialog";
import saveDialog from './save'
import recordDetails from "./details";
import finishDialog from './finish'
import processDialog from './process'
export default {
	name: 'Create Supervision Manage',
	components: {
		saveDialog,
		scSelectFilter,
		selectUserDialog,
		finishDialog,
		recordDetails,
		processDialog
	},
	data() {
		return {
			dialog: {
				save: false,
				detailsSave: false,
				finish:false
			},
			filterData: [
				{
					title: "行程范围",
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
							label: "明日",
							value: "2"
						},
						{
							label: "一周后",
							value: "3"
						},
						{
							label: "一月内",
							value: "4"
						},
						{
							label: "一月后",
							value: "5"
						}
					]
				},
				{
					title: "督查类型",
					key: "eventType",
					multiple: false,
					options: [{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "事件状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					}, {
						value: '0',
						label: '进行中'
					}, {
						value: '1',
						label: '延期中'
					}, {
						value: '2',
						label: '已完成'
					}],
				}
			],
			apiObj: this.$API.supervision.supervision.getSupervisionList,
			selection: [],
			search: {
				date: '',
				eventType: '',
				status: '',
				handedUser: '',
				keyword: null
			}
		}
	},
	mounted() {
		this.getSupervisionConfigForSelect();
	},
	methods: {
		async getSupervisionConfigForSelect() {
			var res = await this.$API.supervision.supervisionConfig.getSupervisionConfigForSelect.get();
			if (res.code == 200) {
				this.filterData[1].options = this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//添加
		sendEvent() {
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
		setFinishStatus(row)
		{
			this.dialog.finish = true
			this.$nextTick(() => {
				this.$refs.finishDialog.open().setData(row);
			})
		},
		setProcess(row)
		{
			this.dialog.processSave = true
			this.$nextTick(() => {
				this.$refs.processDialog.open().setData(row);
			})
		},
		//查看
		table_show(row) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.recordDialog.open().setData(row)
			})
		},
		//删除
		async table_del(row) {
			var res = await this.$API.supervision.supervision.deleteSupervision.post({supervisionId: row.supervisionId});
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
				var supervisionIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					supervisionIdArr.push(this.selection[i].supervisionId);
				}
				const loading = this.$loading();
				var res = await this.$API.supervision.supervision.deleteSupervisionByIds.post({ids: supervisionIdArr});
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
		filterChange(data) {
			this.search.date = data.date;
			this.search.eventType = data.eventType;
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
		},
		//本地更新数据
		handleSaveSuccess() {
			this.$refs.table.refresh()
		},
	}
}
</script>

<style>
</style>
