<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
			</div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="标题 / 摘要"></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="processId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="任务标题" prop="title" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="事件类型" prop="typeName" width="150" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="督查领导" prop="leadUserName" width="100"></el-table-column>
				<el-table-column label="开始时间" prop="beginTime" width="150"></el-table-column>
				<el-table-column label="结束时间" prop="endTime" width="150"></el-table-column>
				<el-table-column label="主办人" prop="holderUserName" width="100"></el-table-column>
				<el-table-column label="状态" prop="status" width="100">
					<template #default="scope">
						<el-tag v-if="scope.row.status=='0'">进行中</el-tag>
						<el-tag v-if="scope.row.status=='1'" type="warning">延期中</el-tag>
						<el-tag v-if="scope.row.status=='2'" type="success">已完成</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="创建时间" prop="createTime" width="150"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="250">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							<el-button text type="primary" size="small" @click="setChangeUserByProcess(scope.row, scope.$index)">转办</el-button>
							<el-button text type="primary" size="small" @click="setDelay(scope.row, scope.$index)">延期</el-button>
							<el-button text type="primary" size="small" @click="createBpm(scope.row, scope.$index)">流程</el-button>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)" v-if="scope.row.status!='2'">处理</el-button>
						</el-button-group>
					</template>
				</el-table-column>
			</scTable>
		</el-main>
	</el-container>
	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSaveSuccess" @closed="dialog.save=false"></save-dialog>
	<changeUser v-if="dialog.changeSave" ref="changeDialog" @success="handleSaveSuccess" @closed="dialog.changeSave=false"></changeUser>
	<delay v-if="dialog.delaySave" ref="delayDialog" @success="handleSaveSuccess" @closed="dialog.delaySave=false"></delay>
	<recordDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></recordDetails>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import saveDialog from './save'
import changeUser from './changeUser'
import recordDetails from './details'
import delay from './delay'
export default {
	name: 'Supervision My Task Manage',
	components: {
		saveDialog,
		changeUser,
		recordDetails,
		scSelectFilter,
		delay,
	},
	data() {
		return {
			dialog: {
				save: false,
				detailsSave:false,
				changeSave:false,
				delaySave:false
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
					title: "事件类型",
					key: "eventType",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "新闻状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					},{
						value: '0',
						label: '未生效'
					},{
						value: '1',
						label: '已生效'
					}],
				}
			],
			apiObj: this.$API.supervision.supervisionProcess.getSupervisionProcessList,
			search: {
				date:'',
				eventType:'',
				status:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getSupervisionConfigForSelect();
	},
	methods: {
		async getSupervisionConfigForSelect()
		{
			var res = await this.$API.supervision.supervisionConfig.getSupervisionConfigForSelect.get();
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//编辑
		setChangeUserByProcess(row) {
			this.dialog.changeSave = true
			this.$nextTick(() => {
				this.$refs.changeDialog.open().setData(row)
			})
		},
		setDelay(row) {
			this.dialog.delaySave = true
			this.$nextTick(() => {
				this.$refs.delayDialog.open().setData(row)
			})
		},
		//编辑
		table_edit(row) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open('edit').setData(row)
			})
		},
		async createBpm(row,index){
			var res = await this.$API.supervision.bpmBySupervisionList.createBpmBySupervisionRule.post({processId:row.processId});
			this.isSaveing = false;
			if (res.code == 200) {
				this.$nextTick(() => {
					this.$router.replace({
						path: '/bpm/handle/dowork',
						query: {
							runId: res.data.runId,
							stepRunId: res.data.stepRunId,
							flowId: res.data.flowId
						}
					})
					this.visible = false;
					this.$message.success("操作成功")
				})
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//查看
		table_show(row) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open().setData(row)
			})
		},
		//搜索
		async upsearch() {
			this.$refs.table.upData(this.search)
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.eventType = data.eventType;
			this.search.status = data.status;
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
