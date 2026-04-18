<template>
	<el-header>
		<el-input v-model="search.keyword" placeholder="标题 / 摘要" clearable></el-input>
		<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
		<el-button type="primary" icon="el-icon-edit-pen" @click="createDiary"></el-button>
	</el-header>
	<el-main class="nopadding infinite-list" v-infinite-scroll="load" style="overflow:auto;height: 100%">
		<el-empty description="暂无记录" :image-size="100" v-if="recordList.length==0"></el-empty>
		<el-card v-for="item in recordList" class="infinite-list-item" :key="item.diaryId"
				 style="cursor: pointer;position: relative;">
			<template v-slot:header>
				<div style="text-overflow: ellipsis;overflow: hidden;white-space: nowrap;" :title="item.title">
					【{{ this.getDiaryType(item.diaryType) }}】{{ item.title }}
				</div>
			</template>
			<sc-water-mark ref="wm" :text="waterMarkContent" :subtext="waterMarkSubtext" :showWater="waterMark=='1'">
				<div v-html="item.content"></div>
				<div style="margin-top:10px">
					<attach-menu :attachIds="item.attachId" :roleFlag="4" :preview="true"></attach-menu>
				</div>
				<div style="margin-top:10px;display: flex">
					<div style="display: contents;">
						<el-avatar :src="item.avatar" size="small"></el-avatar>
					</div>
					<div style="display: inline-block;padding-top:5px;width: 100%">
						<span style="margin-left: 15px">{{ item.createUserName }}</span>
						<span style="float: right;margin-left: 20px">
								<div>
									<el-icon><el-icon-clock/></el-icon>{{ item.createTime }}
								</div>
							</span>
					</div>
				</div>
				<div style="float: right;margin-bottom: 10px">
					<el-button type="text" @click="editDiary(item)">编辑</el-button>
					<el-button type="text" @click="deleteDiary(item)">删除</el-button>
				</div>
			</sc-water-mark>
		</el-card>
	</el-main>
	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSaveSuccess"
				 @closed="dialog.save=false"></save-dialog>
</template>

<script>
import AttachMenu from '@/views/module/attachMenu'
import saveDialog from '@/views/office/workdiary/save'

export default {
	components: {
		saveDialog,
		AttachMenu
	},
	data() {
		return {
			dialog: {
				save: false,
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
				this.getMyDiaryListForApp();
			}
		},
		async getMyDiaryListForApp() {
			let res = await this.$API.office.diary.getMyDiaryListForApp.get(this.search);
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
		getDiaryType(val) {
			if (val == "1") {
				return "工作日志";
			} else if (val == "2") {
				return "个人日志";
			} else {
				return "未知";
			}
		},
		//本地更新数据
		handleSaveSuccess() {
			this.upsearch();
		},
		editDiary(item) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open('edit').setData(item)
			})
		},
		async deleteDiary(item) {
			var res = await this.$API.office.diary.deleteDiary.post({diaryId: item.diaryId});
			if (res.code == 200) {
				//这里选择刷新整个表格 OR 插入/编辑现有表格数据
				this.upsearch();
				this.$message.success("删除成功")
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		createDiary() {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open()
			})
		},
	}
}
</script>
