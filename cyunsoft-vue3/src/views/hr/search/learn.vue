<template>
	<el-container>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="contractId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="人员姓名" prop="userName" width="100"></el-table-column>
				<el-table-column label="学校名称" prop="schoolName" width="150" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="所学专业" prop="major" width="100"></el-table-column>
				<el-table-column label="所获学位" prop="highsetDegreeName" width="100"></el-table-column>
				<el-table-column label="入学日期" prop="beginTime" width="100"></el-table-column>
				<el-table-column label="毕业日期" prop="endTime" width="150"></el-table-column>
				<el-table-column label="证明人" prop="cerifier" width="100"></el-table-column>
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
import recordDetails from '@/views/hr/personfile/learn/details'
export default {
	name: 'My Learn Manage',
	components: {
		recordDetails,
	},
	data() {
		return {
			dialog: {
				detailsSave:false,
			},
			apiObj: this.$API.hr.hrLearn.getMyHrLearnRecordList,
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
