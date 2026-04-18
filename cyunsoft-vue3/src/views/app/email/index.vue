<template>
	<el-header>
		<el-input v-model="search.keyword" placeholder="主题 / 摘要" clearable></el-input>
		<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
		<el-button type="primary" icon="el-icon-edit-pen" @click="sendEmail"></el-button>
	</el-header>
	<el-main class="nopadding infinite-list" v-infinite-scroll="load" style="overflow:auto;height: 100%">
		<el-empty description="暂无记录" :image-size="100" v-if="recordList.length==0"></el-empty>
		<el-card v-for="item in recordList" class="infinite-list-item" :key="item.emailId" style="cursor: pointer;position: relative;" @click="showRecordList(item)">
			<template v-slot:header>
				<div v-if="item.readTime==''||item.readTime==undefined" style="position: absolute;"><sc-icon-new/></div>
				<div style="text-overflow: ellipsis;overflow: hidden;white-space: nowrap;" :title="item.subject">
					{{ item.subject }}
				</div>
			</template>
			<sc-water-mark ref="wm" :text="waterMarkContent" :subtext="waterMarkSubtext" :showWater="waterMark=='1'">
			<div style="text-overflow: ellipsis;overflow: hidden;white-space: nowrap;" :title="item.subheading">{{ item.subheading }}</div>
			<div style="margin-top:10px;display: flex">
				<div style="display: contents;">
					<el-avatar :src="item.avatar" size="small"></el-avatar>
				</div>
				<div style="display: inline-block;padding-top:5px;width: 100%">
					<span style="margin-left: 15px">{{ item.fromUserName }}</span>
					<span style="float: right;margin-left: 20px">
								<div>
									<el-icon><el-icon-clock/></el-icon>{{ item.sendTime }}
								</div>
							</span>
				</div>
			</div>
			</sc-water-mark>
		</el-card>
	</el-main>
	<email-details v-if="dialog.detailsSave" ref="emailsDialog" @closed="dialog.detailsSave=false"></email-details>
	<send-email-dialog v-if="dialog.save" ref="saveDialog" @success="handleSaveSuccess" @closed="dialog.save=false"></send-email-dialog>
</template>

<script>
import sendEmailDialog from '@/views/email/sendEmailDialog'
import emailDetails from "@/views/email/emailDetails";
export default {
	components: {
		emailDetails,
		sendEmailDialog
	},
	data() {
		return {
			dialog: {
				detailsSave:false,
				save: false
			},
			loadFlag:true,
			loadStatus:true,
			recordList: [],
			search: {
				page: 0,
				keyword: ""
			},
			waterMarkContent: '',
			waterMarkSubtext: '',
			waterMark: '0',
		}
	},
	computed: {},
	mounted() {
		this.waterMark = this.$TOOL.data.get("WATER_MARK");
		this.waterMarkContent = this.$TOOL.data.get("WATER_MARK_CONTENT");
		this.waterMarkSubtext = this.$TOOL.data.get("WATER_MARK_SUBTEXT");
	},
	methods: {
		async upsearch() {
			this.recordList = [];
			this.search.page = 0;
			this.loadFlag = true;
			this.load();
		},
		load() {
			if(this.loadFlag&&this.loadStatus) {
				this.loadStatus = false;
				this.getMyEmailAllForApp();
			}
		},
		async getMyEmailAllForApp() {
			let res = await this.$API.email.getMyEmailAllForApp.get(this.search);
			if (res.code == 200) {
				this.recordList = this.recordList.concat(res.data);
				this.search.page = this.search.page + 10;
				this.loadStatus = true;
				if(res.data.length<10)
				{
					this.loadFlag = false
				}
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		showRecordList(item){
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.emailsDialog.open("rece").setData(item);
			})
		},
		sendEmail(){
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open("send")
			})
		},
	}
}
</script>
