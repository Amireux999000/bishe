<template>
	<el-card shadow="hover">
		<template v-slot:header>
			内部邮件
			<div style="float: right;display: inline-flex;color: #FFFFFF;">
				<sc-icon style="cursor: pointer;width: 18px; margin-right: 10px;" @click="reLoadEmail" title="刷新"><el-icon-refresh-right/></sc-icon>
				<sc-icon style="cursor: pointer;width: 18px;" @click="getMoreEmail" title="全部"><el-icon-more-filled/></sc-icon>
			</div>
		</template>
		<div style="height: 210px;text-align: center;">
			<el-table :data="emailList" style="width: 100%" :show-header="false" @row-click="emailDetails" class="customer-table">
				<el-table-column prop="fromUserName" width="120">
					<template #default="scope">
						<div style="display: flex;">
							<el-avatar :src="scope.row.avatar" size="small"></el-avatar>
							<span style="position: absolute;margin-left: 30px;">{{scope.row.fromUserName}}</span>
						</div>
					</template>
				</el-table-column>
				<el-table-column prop="subject" :show-overflow-tooltip="true">
					<template #default="scope">
						<div v-if="scope.row.readTime==''||scope.row.readTime==undefined" style="position: absolute;"><sc-icon-new/></div>
							{{scope.row.subject}}
					</template>
				</el-table-column>
				<el-table-column prop="subject" :show-overflow-tooltip="true">
					<template #default="scope">
						<span style="color:gray;">{{scope.row.subheading}}</span>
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
	<email-details v-if="dialog.detailsSave" ref="emailsDialog" @closed="dialog.detailsSave=false"></email-details>
</template>

<script>
import emailDetails from "@/views/email/emailDetails";
export default {
	components: {
		emailDetails,
	},
	data() {
		return {
			emailList:[],
			dialog: {
				detailsSave:false,
			},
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
		this.getEmailListForDesk();
		this.setTimer();
	},
	methods: {
		reLoadEmail()
		{
			this.getEmailListForDesk();
		},
		getMoreEmail(){
			this.$nextTick(() => {
				this.$router.replace({
					path: '/email',
				})
			})
		},
		async getEmailListForDesk(){
			var res = await this.$API.email.getEmailListForDesk.get();
			if (res.code == 200) {
				this.emailList = res.data
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		emailDetails(row, event, column) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.emailsDialog.open("rece").setData(row);
			})
		},
		setTimer() {
			if(this.timer == null) {
				this.timer = setInterval( () => {
					this.getEmailListForDesk();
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
