<template>
	<el-container>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="contractId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="雇佣者" prop="userName" width="100"></el-table-column>
				<el-table-column label="签约公司" prop="enterprise" width="400" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="合同类型" prop="contractTypeName" width="100"></el-table-column>
				<el-table-column label="合同期限属性" prop="specializationTypeName" width="100"></el-table-column>
				<el-table-column label="签订日期" prop="signTime" width="100"></el-table-column>
				<el-table-column label="生效日期" prop="startTime" width="150"></el-table-column>
				<el-table-column label="终止日期" prop="endTime" width="100"></el-table-column>
				<el-table-column label="应聘岗位" prop="workJobName" width="100"></el-table-column>
				<el-table-column label="签约方式" prop="signTypeName" width="100"></el-table-column>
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
	<contractDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></contractDetails>
</template>

<script>
import contractDetails from '@/views/hr/personfile/contract/details'
export default {
	name: 'My Contract Manage',
	components: {
		contractDetails,
	},
	data() {
		return {
			dialog: {
				detailsSave:false,
			},
			apiObj: this.$API.hr.hrContract.getMyHrContractList,
			search: {
				userId:'',
				date:'',
				contractType:'',
				keyword: null
			}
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
