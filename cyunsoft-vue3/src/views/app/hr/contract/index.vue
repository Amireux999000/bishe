<template>
	<el-main class="nopadding infinite-list" v-infinite-scroll="load" style="overflow:auto;height: 100%">
		<el-empty description="暂无记录" :image-size="100" v-if="recordList.length==0"></el-empty>
		<el-card v-for="item in recordList" class="infinite-list-item" :key="item.contractId" style="cursor: pointer;position: relative;" @click="showRecordList(item)">
			<template v-slot:header>
				<div style="text-overflow: ellipsis;overflow: hidden;white-space: nowrap;" :title="item.title">
					【{{item.contractTypeName}}】{{ item.enterprise }}
				</div>
			</template>
			<sc-water-mark ref="wm" :text="waterMarkContent" :subtext="waterMarkSubtext" :showWater="waterMark=='1'">
			<div style="text-overflow: ellipsis;overflow: hidden;white-space: nowrap;" :title="item.specializationTypeName">
				{{ item.specializationTypeName }}
			</div>
			<div style="margin-top:10px;">
				<div style="display: inline-block">
					签订日期:{{item.signTime}}
				</div>
				<div style="display: inline-block;float: right;">
					<span style="float: right;margin-left: 20px">
						<el-icon><el-icon-clock/></el-icon>{{ item.startTime }}~{{ item.endTime }}
					</span>
				</div>
			</div>
			</sc-water-mark>
		</el-card>
	</el-main>
	<contractDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></contractDetails>
</template>

<script>
import contractDetails from "@/views/hr/personfile/contract/details";
export default {
	components: {
		contractDetails,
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
		load() {
			if(this.loadFlag&&this.loadStatus) {
				this.loadStatus = false;
				this.getMyHrContractListForApp();
			}
		},
		async getMyHrContractListForApp() {
			let res = await this.$API.hr.hrContract.getMyHrContractListForApp.get(this.search);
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
				this.$refs.detailsDialog.open().setData(item)
			})
		}
	}
}
</script>
