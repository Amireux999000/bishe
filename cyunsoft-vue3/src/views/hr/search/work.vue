<template>
	<el-container>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="recordId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="人员姓名" prop="userName" width="100"></el-table-column>
				<el-table-column label="公司名称" prop="compName" width="150" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="部门名称" prop="deptName" width="100"></el-table-column>
				<el-table-column label="职务" prop="post" width="150"></el-table-column>
				<el-table-column label="行业" prop="industry" width="150"></el-table-column>
				<el-table-column label="入职日期" prop="beginTime" width="150"></el-table-column>
				<el-table-column label="离职日期" prop="endTime" width="150"></el-table-column>
				<el-table-column label="证明人" prop="cerifier" width="100"></el-table-column>
				<el-table-column label="发证机构" prop="notifiedBody" width="200" :show-overflow-tooltip="true"></el-table-column>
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
import recordDetails from '@/views/hr/personfile/work/details'
export default {
	name: 'My Work Manage',
	components: {
		recordDetails,
	},
	data() {
		return {
			dialog: {
				detailsSave:false,
			},
			apiObj: this.$API.hr.hrWork.getMyHrWorkRecordList,
		}
	},
	mounted() {
	},
	methods: {
		//查看
		table_show(row) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open('setting').setData(row)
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
