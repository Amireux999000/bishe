<template>
	<el-header>
		<el-input v-model="search.keyword" placeholder="标题 / 摘要" clearable></el-input>
		<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
		<el-button type="primary" icon="el-icon-edit-pen" @click="createDiary"></el-button>
	</el-header>
	<el-main class="nopadding infinite-list" v-infinite-scroll="load" style="overflow:auto;height: 100%">
		<el-empty description="暂无记录" :image-size="100" v-if="recordList.length==0"></el-empty>
		<el-card v-for="item in recordList" class="infinite-list-item" :key="item.recordId" style="cursor: pointer;position: relative;">
			<template v-slot:header>
				<div style="text-overflow: ellipsis;overflow: hidden;white-space: nowrap;" :title="item.title">
					{{ item.title }}
				</div>
			</template>
			<sc-water-mark ref="wm" :text="waterMarkContent" :subtext="waterMarkSubtext" :showWater="waterMark=='1'">
			<div v-html="item.content"></div>
			<div style="margin-top:10px">
				<div v-if="item.attachId!=undefined && item.attachId!=''">
					<el-image v-for="img in item.attachId.split(',')" :src="img" style="height: 100px;width: 100px;margin: 10px 5px 10px 5px"
							  fit="cover" :preview-src-list="item.attachId.split(',')"></el-image>
				</div>
			</div>
			<div style="margin-top:10px;display: flex">
				<div style="display: contents;">
					<el-avatar :src="item.avatar" size="small"></el-avatar>
				</div>
				<div style="display: inline-block;padding-top:5px;width: 100%">
					<span style="margin-left: 15px">{{ item.createUserName }}</span>
					<span style="float: right;margin-left: 20px">
								<div>
									<el-icon><el-icon-clock/></el-icon>{{showtime(item.createTime)}}
								</div>
							</span>
				</div>
			</div>
			<div style="float: right;margin-bottom: 10px">
				<el-button type="text" @click="commRecord(item)" v-if="item.commFlag=='1'">评论</el-button>
				<el-button type="text" @click="editRecord(item)" v-if="item.createUser==accountId">编辑</el-button>
				<el-button type="text" @click="deleteRecord(item)" v-if="item.createUser==accountId">删除</el-button>
			</div>
			</sc-water-mark>
		</el-card>
	</el-main>
	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSaveSuccess" @closed="dialog.save=false"></save-dialog>
	<comm-save-dialog v-if="dialog.commSave" ref="commSaveDialog" @closed="dialog.save=false"></comm-save-dialog>
</template>

<script>
import saveDialog from '@/views/info/dynamics/save'
import commSaveDialog from "@/views/info/dynamics/commsave.vue";
export default {
	components: {
		commSaveDialog,
		saveDialog,
	},
	data() {
		return {
			dialog: {
				commSave:false,
				save:false,
			},
			loadFlag:true,
			loadStatus:true,
			recordList: [],
			accountId:'',
			search: {
				page: 0,
				keyword: ""
			},
			waterMarkContent: '',
			waterMarkSubtext: '',
			waterMark: '0',
		}
	},
	mounted() {
		this.waterMark = this.$TOOL.data.get("WATER_MARK");
		this.waterMarkContent = this.$TOOL.data.get("WATER_MARK_CONTENT");
		this.waterMarkSubtext = this.$TOOL.data.get("WATER_MARK_SUBTEXT");
		this.accountId = this.$TOOL.data.get('USER_INFO').accountId;
	},
	computed: {},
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
				this.getMyDiaryListForApp();
			}
		},
		async getMyDiaryListForApp() {
			let res = await this.$API.info.dynamics.getDynamicsRecordList.get(this.search);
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
		//本地更新数据
		handleSaveSuccess() {
			this.upsearch();
		},
		editRecord(item){
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open('edit').setData(item)
			})
		},
		commRecord(item)
		{
			this.dialog.commSave = true
			this.$nextTick(() => {
				this.$refs.commSaveDialog.open().setData(item)
			})
		},
		async deleteRecord(item){
			var res = await this.$API.info.dynamics.deleteDynamicsRecord.post({recordId: item.recordId});
			if(res.code == 200){
				//这里选择刷新整个表格 OR 插入/编辑现有表格数据
				this.upsearch();
				this.$message.success("删除成功")
			}else{
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		createDiary() {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open()
			})
		},
		showtime(time) {
			let date =
				typeof time === "number"
					? new Date(time)
					: new Date((time || "").replace(/-/g, "/"));
			let diff = (new Date().getTime() - date.getTime()) / 1000;
			let dayDiff = Math.floor(diff / 86400);

			let isValidDate =
				Object.prototype.toString.call(date) === "[object Date]" &&
				!isNaN(date.getTime());

			if (!isValidDate) {
				window.console.error("不是有效日期格式");
			}
			const formatDate = function(date) {
				let today = new Date(date);
				let year = today.getFullYear();
				let month = ("0" + (today.getMonth() + 1)).slice(-2);
				let day = ("0" + today.getDate()).slice(-2);
				let hour = today.getHours();
				let minute = today.getMinutes();
				let second = today.getSeconds();
				return `${year}-${month}-${day} ${hour}:${minute}:${second}`;
			};

			if (isNaN(dayDiff) || dayDiff < 0 || dayDiff >= 31) {
				return formatDate(date);
			}
			return (
				(dayDiff === 0 &&
					((diff < 60 && "刚刚") ||
						(diff < 120 && "1分钟前") ||
						(diff < 3600 && Math.floor(diff / 60) + "分钟前") ||
						(diff < 7200 && "1小时前") ||
						(diff < 86400 && Math.floor(diff / 3600) + "小时前"))) ||
				(dayDiff === 1 && "昨天") ||
				(dayDiff < 7 && dayDiff + "天前") ||
				(dayDiff < 31 && Math.ceil(dayDiff / 7) + "周前")
			);
		},
	}
}
</script>
