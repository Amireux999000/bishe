<template>
	<el-card shadow="hover">
		<template v-slot:header>
			通知公告
			<div style="float: right;display: inline-flex;color: #FFFFFF;">
				<sc-icon style="cursor: pointer;width: 18px; margin-right: 10px;" @click="reLoadNotice" title="刷新"><el-icon-refresh-right/></sc-icon>
				<sc-icon style="cursor: pointer;width: 18px;" @click="getMoreNotice" title="全部"><el-icon-more-filled/></sc-icon>
			</div>
		</template>
		<div style="height: 210px;text-align: center;">
			<el-table :data="noticeList" style="width: 100%" :show-header="false" @row-click="showNoticeDetails" class="customer-table">
				<el-table-column prop="noticeTitle" :show-overflow-tooltip="true">
					<template #default="scope">
						<div v-if="scope.row.readStatus=='0'" style="position: absolute;"><sc-icon-new/></div>
							{{scope.row.noticeTitle}}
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
	<noticeDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></noticeDetails>
</template>

<script>
import noticeDetails from '@/views/info/notice/noticeDetails'
export default {
	components: {
		noticeDetails
	},
	data() {
		return {
			dialog: {
				detailsSave:false,
			},
			noticeList:[],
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
		this.getMyNoticeForDesk();
		this.setTimer();
	},
	methods: {
		reLoadNotice(){
			this.getMyNoticeForDesk();
		},
		getMoreNotice(){
			this.$nextTick(() => {
				this.$router.replace({
					path: '/info/notice/mynotice',
				})
			})
		},
		async getMyNoticeForDesk(){
			var res = await this.$API.info.notice.getMyNoticeListForDesk.get();
			if (res.code == 200) {
				this.noticeList = res.data
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		showNoticeDetails(row, event, column) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open('read').setData(row)
			})
		},
		setTimer() {
			if(this.timer == null) {
				this.timer = setInterval( () => {
					this.getMyNoticeForDesk();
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
