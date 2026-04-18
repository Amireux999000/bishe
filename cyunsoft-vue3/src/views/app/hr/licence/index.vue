<template>
	<el-main class="nopadding infinite-list" v-infinite-scroll="load" style="overflow:auto;height: 100%">
		<el-empty description="暂无记录" :image-size="100" v-if="recordList.length==0"></el-empty>
		<el-card v-for="item in recordList" class="infinite-list-item" :key="item.licenceId" style="cursor: pointer;position: relative;" @click="showRecordList(item)">
			<template v-slot:header>
				<div style="text-overflow: ellipsis;overflow: hidden;white-space: nowrap;" :title="item.licenceCode">
					【{{item.licenceTypeName}}】{{ item.name }}
				</div>
			</template>
			<sc-water-mark ref="wm" :text="waterMarkContent" :subtext="waterMarkSubtext" :showWater="waterMark=='1'">
			<div style="text-overflow: ellipsis;overflow: hidden;white-space: nowrap;">
				有效期:{{ item.beginTime }}~{{item.endTime}}
			</div>
			<div style="margin-top:10px;display: flex">
				发证机构:{{ item.notifiedBody }}
			</div>
			</sc-water-mark>
		</el-card>
	</el-main>
	<licenceDetails v-if="dialog.detailsSave" ref="licenceDialog" @closed="dialog.detailsSave=false"></licenceDetails>
</template>

<script>
import licenceDetails from "@/views/hr/personfile/licence/details";
export default {
	components: {
		licenceDetails,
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
				this.getHrLicenceListForApp();
			}
		},
		async getHrLicenceListForApp() {
			let res = await this.$API.hr.hrLicence.getHrLicenceListForApp.get(this.search);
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
				this.$refs.licenceDialog.open().setData(item);
			})
		}
	}
}
</script>
