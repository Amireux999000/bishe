<template>
	<el-main class="nopadding infinite-list" v-infinite-scroll="load" style="overflow:auto;height: 100%">
		<el-empty description="暂无记录" :image-size="100" v-if="recordList.length==0"></el-empty>
		<el-card v-for="item in recordList" class="infinite-list-item" :key="item.recordId" style="cursor: pointer;position: relative;" @click="showRecordList(item)">
			<template v-slot:header>
				<div v-if="item.readStatus=='false'" style="position: absolute;"><sc-icon-new/></div>
				<div style="text-overflow: ellipsis;overflow: hidden;white-space: nowrap;" :title="item.title">
					【{{item.ledActTypeName}}】{{ item.title }}
				</div>
			</template>
			<sc-water-mark ref="wm" :text="waterMarkContent" :subtext="waterMarkSubtext" :showWater="waterMark=='1'">
			<div style="text-overflow: ellipsis;overflow: hidden;white-space: nowrap;">
				行程:{{ item.beginTime }}~{{item.endTime}}
			</div>
			<div style="margin-top:10px;display: flex">
				<div style="display: contents;">
					<el-avatar :src="item.avatar" size="small"></el-avatar>
				</div>
				<div style="display: inline-block;padding-top:5px;width: 100%">
					<span style="margin-left: 15px">{{ item.leaderUserName }}</span>
					<span style="float: right;margin-left: 20px">
								<div>
									<el-icon><el-icon-clock/></el-icon>{{ item.createTime }}
								</div>
							</span>
				</div>
			</div>
			</sc-water-mark>
		</el-card>
	</el-main>
	<leadActDetails v-if="dialog.detailsSave" ref="leadActDialog" @closed="dialog.detailsSave=false"></leadActDetails>
</template>

<script>
import leadActDetails from "@/views/info/leaderactivity/leadActDetails";
export default {
	components: {
		leadActDetails,
	},
	data() {
		return {
			dialog: {
				detailsSave:false,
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
				this.getMyLeadActivityForApp();
			}
		},
		async getMyLeadActivityForApp() {
			let res = await this.$API.info.leadActivity.getMyLeadActivityForApp.get(this.search);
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
				this.$refs.leadActDialog.open().setData(item);
			})
		}
	}
}
</script>
