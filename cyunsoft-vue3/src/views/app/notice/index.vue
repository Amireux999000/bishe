<template>
	<el-header>
		<el-input v-model="search.keyword" placeholder="标题 / 摘要" clearable></el-input>
		<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
	</el-header>
	<el-main class="nopadding infinite-list" v-infinite-scroll="load" style="overflow:auto;height: 100%">
		<el-empty description="暂无记录" :image-size="100" v-if="recordList.length==0"></el-empty>
		<el-card v-for="item in recordList" class="infinite-list-item" :key="item.noticeId" style="cursor: pointer;position: relative;" @click="showRecordList(item)">
			<template v-slot:header>
				<div v-if="item.readStatus=='false'" style="position: absolute;"><sc-icon-new/></div>
				<div style="text-overflow: ellipsis;overflow: hidden;white-space: nowrap;" :title="item.noticeTitle">
					【{{item.noticeTypeName}}】{{ item.noticeTitle }}
				</div>
			</template>
			<sc-water-mark ref="wm" :text="waterMarkContent" :subtext="waterMarkSubtext" :showWater="waterMark=='1'">
			<div style="text-overflow: ellipsis;overflow: hidden;white-space: nowrap;" :title="item.subheading">
				{{ item.subheading }}
			</div>
			<div style="margin-top:10px;display: flex">
				<div style="display: contents;">
					<el-avatar :src="item.avatar" size="small"></el-avatar>
				</div>
				<div style="display: inline-block;padding-top:5px;width: 100%">
					<span style="margin-left: 15px">{{ item.createUser }}</span>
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
	<noticeDetails v-if="dialog.detailsSave" ref="noticeDialog" @closed="dialog.detailsSave=false"></noticeDetails>
</template>

<script>
import noticeDetails from "@/views/info/notice/noticeDetails";
export default {
	components: {
		noticeDetails,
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
			waterMarkContent:'',
			waterMarkSubtext:'',
			waterMark:'0',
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
				this.getMyNoticeListForApp();
			}
		},
		async getMyNoticeListForApp() {
			let res = await this.$API.info.notice.getMyNoticeListForApp.get(this.search);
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
				this.$refs.noticeDialog.open().setData(item);
			})
		}
	}
}
</script>
