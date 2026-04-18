<template>
	<el-header>
		<el-input v-model="search.keyword" placeholder="标题 / 摘要" clearable></el-input>
		<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
	</el-header>
	<el-main class="nopadding infinite-list" v-infinite-scroll="load" style="overflow:auto;height: 100%">
		<el-empty description="暂无记录" :image-size="100" v-if="recordList.length==0"></el-empty>
		<el-card v-for="item in recordList" class="infinite-list-item" :key="item.newsId"
				 style="cursor: pointer;position: relative;" @click="showRecordList(item)">
			<template v-slot:header>
				<div v-if="item.readStatus=='false'" style="position: absolute;">
					<sc-icon-new/>
				</div>
				<div style="text-overflow: ellipsis;overflow: hidden;white-space: nowrap;" :title="item.newsTitle">
					【{{ item.newsTypeName }}】{{ item.newsTitle }}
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
									<el-icon><el-icon-clock/></el-icon>{{ item.createTime }}
								</div>
							</span>
					</div>
				</div>
			</sc-water-mark>
		</el-card>
	</el-main>
	<newsDetails v-if="dialog.detailsSave" ref="newsDialog" @closed="dialog.detailsSave=false"></newsDetails>
</template>

<script>
import newsDetails from "@/views/info/news/newsDetails";

export default {
	components: {
		newsDetails,
	},
	data() {
		return {
			dialog: {
				detailsSave: false,
			},
			loadFlag: true,
			loadStatus: true,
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
			if (this.loadFlag && this.loadStatus) {
				this.loadStatus = false;
				this.getMyNewsListForApp();
			}
		},
		async getMyNewsListForApp() {
			let res = await this.$API.info.news.getMyNewsListForApp.get(this.search);
			if (res.code == 200) {
				this.recordList = this.recordList.concat(res.data);
				this.search.page = this.search.page + 10;
				this.loadStatus = true;
				if (res.data.length < 10) {
					this.loadFlag = false
				}
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		showRecordList(item) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.newsDialog.open().setData(item);
			})
		}
	}
}
</script>
