<template>
	<el-card shadow="hover">
		<template v-slot:header>
			工作计划
			<div style="float: right;display: inline-flex;color: #FFFFFF;">
				<sc-icon style="cursor: pointer;width: 18px; margin-right: 10px;" @click="reWorkPlan" title="刷新"><el-icon-refresh-right/></sc-icon>
				<sc-icon style="cursor: pointer;width: 18px;" @click="getMoreData" title="全部"><el-icon-more-filled/></sc-icon>
			</div>
		</template>
		<div style="height: 210px;text-align: center;">
			<el-table :data="dataList" style="width: 100%;cursor: pointer" :show-header="false" @row-click="showDataDetails" class="customer-table">
				<el-table-column prop="planTypeName" width="100" :show-overflow-tooltip="true">
					<template #default="scope">
							【{{scope.row.planTypeName}}】
					</template>
				</el-table-column>
				<el-table-column prop="title" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column prop="holdUserName" width="100">
					<template #default="scope">
						<div title="负责人">
							{{scope.row.holdUserName}}
						</div>
					</template>
				</el-table-column>
				<el-table-column prop="supUserName" width="100">
					<template #default="scope">
						<div title="督查领导">
							{{scope.row.supUserName}}
						</div>
					</template>
				</el-table-column>
				<el-table-column prop="createTime" width="180" align="center">
					<template #default="scope">
							{{scope.row.createTime}}
					</template>
				</el-table-column>
			</el-table>
		</div>
	</el-card>
	<data-details v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></data-details>
</template>

<script>
import dataDetails from "@/views/office/workplan/workPlanDetails";
export default {
	components: {
		dataDetails,
	},
	data() {
		return {
			dialog: {
				detailsSave: false
			},
			dataList:[],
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
		this.getMyWorkPlanForDesk();
		this.setTimer();
	},
	methods: {
		reWorkPlan(){
			this.getMyWorkPlanForDesk();
		},
		getMoreData(){
			this.$nextTick(() => {
				this.$router.replace({
					path: '/info/office/myworkplan/index',
				})
			})
		},
		async getMyWorkPlanForDesk(){
			var res = await this.$API.office.workPlan.getMyWorkPlanForDesk.get();
			if (res.code == 200) {
				this.dataList = res.data
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		showDataDetails(row, event, column) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open().setData(row)
			})
		},
		setTimer() {
			if(this.timer == null) {
				this.timer = setInterval( () => {
					this.getMyWorkPlanForDesk();
				}, this.$TOOL.data.get("MSG_TIME"))
			}
		}
	}
}
</script>
<style scoped>
:deep(.el-card__header){
	background: rgba(64, 158, 255, 0.6);
	color: white;
	padding: 10px 20px 10px 20px;
}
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
