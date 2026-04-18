<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
			</div>
			<div class="left-panel"> </div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="任务名称" clearable></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="taskId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="任务名称" prop="taskName" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="子任务" prop="text" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="任务类型" prop="taskTypeName" width="100"></el-table-column>
				<el-table-column label="开始时间" prop="startDate" width="150"></el-table-column>
				<el-table-column label="工作量" prop="duration" width="100">
					<template #default="scope">
						{{scope.row.duration}}/天
					</template>
				</el-table-column>
				<el-table-column label="当前状态" prop="status" width="100">
					<template #default="scope">
						<el-button type="success" size="small" v-if="scope.row.status==='1'">已完成</el-button>
						<el-button type="danger" size="small" v-else>进行中</el-button>
					</template>
				</el-table-column>
				<el-table-column label="当前进度" prop="progress" width="100">
					<template #default="scope">
						{{scope.row.progress*100}}%
					</template>
				</el-table-column>
				<el-table-column label="督查领导" prop="supervisorUserName" width="100"></el-table-column>
				<el-table-column label="创建人" prop="createUserName" width="100"></el-table-column>
				<el-table-column label="创建时间" prop="createTime" width="150"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="120">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="showGantt(scope.row, scope.$index)">查看</el-button>
							<el-button text type="primary" size="small" @click="handTask(scope.row, scope.$index)">办理</el-button>
						</el-button-group>
					</template>
				</el-table-column>
			</scTable>
		</el-main>
	</el-container>
	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSaveSuccess" @closed="dialog.save=false"></save-dialog>
	<gantt-details v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></gantt-details>
</template>

<script>
import ganttDetails from '@/views/office/task/gantt/index'
import scSelectFilter from '@/components/scSelectFilter'
import saveDialog from './save'
export default {
	name: 'My Hold Task',
	components: {
		scSelectFilter,ganttDetails,saveDialog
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
					title: "任务类型",
					key: "taskType",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "当前状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					},{
						value: '0',
						label: '进行中'
					},{
						value: '1',
						label: '已结束'
					}],
				}
			],

			apiObj: this.$API.office.task.getMyTaskWorkList,
			search: {
				date:'',
				taskType:'',
				status:'',
				queryType:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getSysDicByCode();
	},
	methods: {
		async getSysDicByCode()
		{
			var res = await this.$API.system.sysDic.getSysDicByCode.get({code:'taskType'});
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.taskType = data.taskType;
			this.search.status = data.status;
			this.search.queryType = data.queryType;
			this.$refs.table.upData(this.search)
		},
		//查看
		showGantt(row) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open().setData(row)
			})
		},
		handTask(row)
		{
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open('edit').setData(row)
			})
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
