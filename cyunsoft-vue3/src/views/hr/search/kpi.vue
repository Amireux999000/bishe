<template>
	<el-container>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="planId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="考核标题" prop="title" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="被考核人" prop="userName" width="150"></el-table-column>
				<el-table-column label="开始时间" prop="beginTime" width="100"></el-table-column>
				<el-table-column label="结束时间" prop="endTime" width="100"></el-table-column>
				<el-table-column label="考核总分" prop="score" width="100">
					<template #default="scope">
						{{scope.row.score}}/分
					</template>
				</el-table-column>
				<el-table-column label="考核人" prop="chargeUserName" width="100"></el-table-column>
				<el-table-column label="考核时间" prop="createTime" width="150"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="100">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
						</el-button-group>
					</template>
				</el-table-column>
			</scTable>
		</el-main>
	</el-container>
	<recordDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></recordDetails>
</template>

<script>
import recordDetails from '@/views/hr/kpi/start/details'
export default {
	name: 'My KPI Manage',
	components: {
		recordDetails,
	},
	data() {
		return {
			dialog: {
				detailsSave:false,
			},
			apiObj: this.$API.hr.hrKpiPlan.getMyKpiPlanForList,
		}
	},
	mounted() {
	},
	methods: {
		//查看
		table_show(row) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open().setData(row)
			})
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
