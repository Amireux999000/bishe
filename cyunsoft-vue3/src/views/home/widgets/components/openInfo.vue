<template>
	<el-card shadow="hover">
		<template v-slot:header>
			政务公开
			<div style="float: right;display: inline-flex;color: #FFFFFF;">
				<sc-icon style="cursor: pointer;width: 18px; margin-right: 10px;" @click="reLoadOpenInfo" title="刷新"><el-icon-refresh-right/></sc-icon>
				<sc-icon style="cursor: pointer;width: 18px;" @click="getMoreOpenInfo" title="全部"><el-icon-more-filled/></sc-icon>
			</div>
		</template>
		<div style="height: 210px;text-align: center;">
			<el-table :data="openInfo" style="width: 100%" :show-header="false" @row-click="showOpenInfoDetails" class="customer-table">
				<el-table-column prop="title" :show-overflow-tooltip="true">
					<template #default="scope">
						<div v-if="scope.row.readStatus=='0'" style="position: absolute;"><sc-icon-new/></div>
						{{scope.row.title}}
					</template>
				</el-table-column>
				<el-table-column prop="infoTypeName" width="180" align="center">
					<template #default="scope">
						【{{scope.row.infoTypeName}}】
					</template>
				</el-table-column>
				<el-table-column prop="sendTime" width="180" align="center">
					<template #default="scope">
						{{scope.row.sendTime}}
					</template>
				</el-table-column>
			</el-table>
		</div>
	</el-card>
	<infoDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></infoDetails>
</template>

<script>
import infoDetails from '@/views/info/openinfo/details'
export default {
	components: {
		infoDetails
	},
	data() {
		return {
			dialog: {
				detailsSave:false,
			},
			openInfo:[],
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
		this.getOpenInfoListForDesk();
		this.setTimer();
	},
	methods: {
		reLoadOpenInfo(){
			this.getOpenInfoListForDesk();
		},
		getMoreOpenInfo(){
			this.$nextTick(() => {
				this.$router.replace({
					path: '/info/openinfo/myopeninfo',
				})
			})
		},
		async getOpenInfoListForDesk(){
			var res = await this.$API.info.openInfo.getOpenInfoListForDesk.get();
			if (res.code == 200) {
				this.openInfo = res.data
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		showOpenInfoDetails(row, event, column) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open('read').setData(row)
			})
		},
		setTimer() {
			if(this.timer == null) {
				this.timer = setInterval( () => {
					this.getOpenInfoListForDesk();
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
