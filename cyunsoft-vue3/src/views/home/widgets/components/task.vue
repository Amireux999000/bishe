<template>
	<el-card shadow="hover">
		<template v-slot:header>
			我的任务
			<div style="float: right;display: inline-flex;color: #FFFFFF;">
				<sc-icon style="cursor: pointer;width: 18px; margin-right: 10px;" @click="reLoadTaskData" title="刷新"><el-icon-refresh-right/></sc-icon>
				<sc-icon style="cursor: pointer;width: 18px;" @click="getMoreTaskData" title="全部"><el-icon-more-filled/></sc-icon>
			</div>
		</template>
		<div style="height: 210px;text-align: center;">
			<el-table :data="taskDataList" style="width: 100%;cursor: pointer;" :show-header="false" @row-click="holdTaskData" class="customer-table">
				<el-table-column prop="taskName" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column prop="text" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column prop="progress" width="120" align="center">
					<template #default="scope">
						<el-progress :percentage="scope.row.progress*100"></el-progress>
					</template>
				</el-table-column>
				<el-table-column prop="duration" width="80" align="center">
					<template #default="scope">
						{{scope.row.duration}}天
					</template>
				</el-table-column>
				<el-table-column prop="startDate" width="100" align="center">
				</el-table-column>
			</el-table>
		</div>
	</el-card>
	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSaveSuccess" @closed="dialog.save=false"></save-dialog>
</template>

<script>
import saveDialog from '@/views/office/task/mytask/save'
export default {
	components: {
		saveDialog
	},
	data() {
		return {
			dialog: {
				save:false
			},
			taskDataList:[],
			timer:null
		}
	},
	created() {
		clearInterval(this.timer)
		this.timer = null
	},
	beforeUnmount() {
		clearInterval(this.timer);
		this.timer = null
	},
	mounted() {
		this.getMyTaskListForDesk();
		this.setTimer();
	},
	methods: {
		reLoadTaskData(){
			this.getMyTaskListForDesk();
		},
		getMoreTaskData(){
			this.$nextTick(() => {
				this.$router.replace({
					path: '/office/task/mytask',
				})
			})
		},
		async getMyTaskListForDesk(){
			var res = await this.$API.office.task.getMyTaskListForDesk.get();
			if (res.code == 200) {
				this.taskDataList = res.data
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		holdTaskData(row, event, column) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open('edit').setData(row)
			})
		},
		//本地更新数据
		handleSaveSuccess() {
			this.getMyTaskListForDesk();
		},
		setTimer() {
			if(this.timer == null) {
				this.timer = setInterval( () => {
					this.getMyTaskListForDesk();
				}, this.$TOOL.data.get("MSG_TIME"))
			}
		}
	}
}
</script>
<style scoped>
:deep(.el-table tr){
	cursor: pointer;
}
.customer-table th {
	border: none;
}

.customer-table td, .customer-table th.is-leaf {
	border: none;
}

.el-table--border, .el-table--group {
	border: none;
}

.customer-table thead tr th.is-leaf {
	border: 1px solid #EBEEF5;
	border-right: none;
}

.customer-table thead tr th:nth-last-of-type(2) {
	border-right: 1px solid #EBEEF5;
}

.el-table--border::after, .el-table--group::after {
	width: 0;
}

.customer-table::before {
	width: 0;
}

.customer-table .el-table__fixed-right::before, .el-table__fixed::before {
	width: 0;
}

.el-table--border th.gutter:last-of-type {
	border: 1px solid #EBEEF5;
	border-left: none;
}
</style>
