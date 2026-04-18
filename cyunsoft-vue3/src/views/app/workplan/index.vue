<template>
	<el-header>
		<el-input v-model="search.keyword" placeholder="标题 / 摘要" clearable></el-input>
		<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
	</el-header>
	<el-main class="nopadding infinite-list" v-infinite-scroll="load" style="overflow:auto;height: 100%">
		<el-card v-for="item in recordList" class="infinite-list-item" :key="item.planId"
				 style="cursor: pointer;position: relative;" @click="showRecordList(item)">
			<template v-slot:header>
				<div v-if="item.readStatus=='false'" style="position: absolute;">
					<sc-icon-new/>
				</div>
				<div style="text-overflow: ellipsis;overflow: hidden;white-space: nowrap;" :title="item.title">
					【{{ item.planTypeName }}】{{ item.title }}
				</div>
			</template>
			<sc-water-mark ref="wm" :text="waterMarkContent" :subtext="waterMarkSubtext" :showWater="waterMark=='1'">
				<div style="text-overflow: ellipsis;overflow: hidden;white-space: nowrap;" :title="item.subheading">
					{{ item.subheading }}
				</div>
				<div style="margin-top:10px;display: flex">
					<div style="display: contents;">
						<el-button type="primary" size="small" v-if="item.status==='0'">进行中</el-button>
						<el-button type="success" size="small" v-else-if="item.status==='1'">已结束</el-button>
						<el-button type="danger" size="small" v-else-if="item.status==='2'">已挂起</el-button>
						<el-button type="info" size="small" v-else>未知</el-button>
					</div>
					<div style="display: inline-block;padding-top:5px;width: 100%">
					<span style="float: right;margin-left: 20px">
						<el-icon><el-icon-clock/></el-icon>{{ item.beginTime }}~{{ item.endTime }}
					</span>
					</div>
				</div>
			</sc-water-mark>
		</el-card>
	</el-main>
	<work-plan-details v-if="dialog.detailsSave" ref="workPlanDetailsDialog"
					   @closed="dialog.detailsSave=false"></work-plan-details>
</template>

<script>
import WorkPlanDetails from "@/views/office/workplan/workPlanDetails";

export default {
	components: {
		WorkPlanDetails,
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
				this.getMyWorkPlanListForApp();
			}
		},
		async getMyWorkPlanListForApp() {
			let res = await this.$API.office.workPlan.getMyWorkPlanListForApp.get(this.search);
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
				this.$refs.workPlanDetailsDialog.open().setData(item);
			})
		}
	}
}
</script>
