<template>
	<el-container>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="licenceId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="持证人员" prop="userName" width="100"></el-table-column>
				<el-table-column label="证照编号" prop="licenceCode" width="150" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="证照类型" prop="licenceTypeName" width="100"></el-table-column>
				<el-table-column label="证照名称" prop="name" width="100"></el-table-column>
				<el-table-column label="生效日期" prop="beginTime" width="150"></el-table-column>
				<el-table-column label="终止日期" prop="endTime" width="100"></el-table-column>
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
import recordDetails from '@/views/hr/personfile/licence/details'
export default {
	name: 'My Licence Manage',
	components: {
		recordDetails,
	},
	data() {
		return {
			dialog: {
				detailsSave:false,
			},
			apiObj: this.$API.hr.hrLicence.getMyHrLicenceList,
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
