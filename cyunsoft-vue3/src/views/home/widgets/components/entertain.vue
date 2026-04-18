<template>
	<el-card shadow="hover">
		<template v-slot:header>
			招待管理
			<div style="float: right;display: inline-flex;color: #FFFFFF;">
				<sc-icon style="cursor: pointer;width: 18px; margin-right: 10px;" @click="reLoadList" title="刷新"><el-icon-refresh-right/></sc-icon>
				<sc-icon style="cursor: pointer;width: 18px;" @click="getMoreRecord" title="全部"><el-icon-more-filled/></sc-icon>
			</div>
		</template>
		<div style="height: 210px;text-align: center;">
			<el-table :data="dataList" style="width: 100%" :show-header="false" @row-click="showRecordDetails" class="customer-table">
				<el-table-column prop="title" :show-overflow-tooltip="true">
					<template #default="scope">
						{{scope.row.title}}
					</template>
				</el-table-column>
				<el-table-column prop="entertainTypeName" width="100" align="center"></el-table-column>
				<el-table-column prop="diningTypeName" width="100" align="center"></el-table-column>
				<el-table-column prop="userCount" width="100" align="center">
					<template #default="scope">
						{{scope.row.userCount}}/人
					</template>
				</el-table-column>
				<el-table-column prop="entertainTime" width="120" align="center">
					<template #default="scope">
						{{scope.row.entertainTime}}
					</template>
				</el-table-column>
			</el-table>
		</div>
	</el-card>
	<recordDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></recordDetails>
</template>

<script>
import recordDetails from '@/views/office/entertain/enter/details'
export default {
	components: {
		recordDetails
	},
	data() {
		return {
			dialog: {
				detailsSave:false,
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
		this.getMyEntertainListForDesk();
		this.setTimer();
	},
	methods: {
		reLoadList(){
			this.getMyEntertainListForDesk();
		},
		getMoreRecord(){
			this.$nextTick(() => {
				this.$router.replace({
					path: '/office/entertain/search',
				})
			})
		},
		async getMyEntertainListForDesk(){
			var res = await this.$API.office.entertain.getMyEntertainListForDesk.get();
			if (res.code == 200) {
				this.dataList = res.data
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		showRecordDetails(row, event, column) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open('read').setData(row)
			})
		},
		setTimer() {
			if(this.timer == null) {
				this.timer = setInterval( () => {
					this.getMyEntertainListForDesk();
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
