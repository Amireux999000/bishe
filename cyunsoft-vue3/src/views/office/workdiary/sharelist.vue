<template>
	<el-header>
		<div class="left-panel">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</div>
		<div class="right-panel">
			<div class="right-panel-search">
				<el-input v-model="search.keyword" placeholder="日志标题" clearable></el-input>
				<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
			</div>
		</div>
	</el-header>
	<el-main class="nopadding">
		<scTable ref="table" :apiObj="apiObj" row-key="diaryId" stripe remoteSort remoteFilter :show-header="false">
			<el-table-column :show-overflow-tooltip="true">
				<template #default="scope">
					<el-card shadow="hover" :header="`【`+this.getDiaryType(scope.row.diaryType)+`】《`+scope.row.title+`》`+scope.row.diaryDay" class="diary-item">
						<el-avatar :src="scope.row.avatar" size="small"></el-avatar>
						<span style="font-size: 14px;margin-left: 10px;position: relative;top:-8px">{{ scope.row.userName }}</span>
						<span style="float: right">{{ scope.row.createTime }}</span>
						<div v-html="scope.row.content"></div>
						<div style="margin-top:10px">
							<attach-menu :attachIds="scope.row.attachId" :roleFlag="scope.row.attachRole" :preview="true"></attach-menu>
						</div>
						<div >

						</div>
						<div v-if="diaryConfig.commStatus=='1'">

							<div style="float: right;margin-bottom: 10px">
								<el-button type="text" @click="commentsDiary(scope.row)">评论</el-button>
							</div>
						</div>
					</el-card>
				</template>
			</el-table-column>
		</scTable>
	</el-main>
	<comm-dialog v-if="dialog.save" ref="commDialog" @success="handleSaveSuccess" @closed="dialog.save=false"></comm-dialog>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import AttachMenu from '@/views/module/attachMenu'
import CommDialog from "@/views/office/workdiary/commDialog";

export default {
	name: 'Share Diary',
	components: {
		CommDialog,
		scSelectFilter,
		AttachMenu,
	},
	data() {
		return {
			dialog:{
				save:false
			},
			diaryConfig: {},
			apiObj: this.$API.office.diary.getShareDiaryList,

			form:{
				content:"",
			},
			filterData: [
				{
					title: "日期范围",
					key: "date",
					multiple: false,
					options: [
						{
							label: "全部",
							value: ""
						},
						{
							label: "今日",
							value: "1"
						},
						{
							label: "昨日",
							value: "2"
						},
						{
							label: "一周内",
							value: "3"
						},
						{
							label: "一月内",
							value: "4"
						},
						{
							label: "一月前",
							value: "5"
						}
					]
				}
			],
			search: {
				date:'',
				createUser: "",
				keyword: "",
			}
		}
	},
	mounted() {
		this.getDiaryConfig();
	},
	methods: {
		getDiaryType(val) {
			if (val == "1") {
				return "工作日志";
			} else if (val == "2") {
				return "个人日志";
			} else {
				return "未知";
			}
		},
		commentsDiary(row) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.commDialog.open().setData(row);
			})
		},
		async getDiaryConfig() {
			var res = await this.$API.office.diary.getDiaryConfig.get();
			if (res.code == 200) {
				this.diaryConfig = res.data;
			}
		},
		getShareDiaryListByUser(createUser) {
			this.search.createUser = createUser;
			this.$refs.table.upData(this.search)
		},
		filterChange(data) {
			this.search.date = data.date;
			this.$refs.table.upData(this.search)
		},
		//本地更新数据
		handleSaveSuccess() {
			this.$refs.table.refresh()
		},
		//搜索
		upsearch() {
			this.$refs.table.upData(this.search)
		},
	}
}
</script>

<style scoped>
.diary-item {
	margin-left: 10%;
	width: 80%;
}

:deep(.el-calendar__header) {
	padding: 0px 0px 10px 0px;
}

:deep(.el-calendar-table .el-calendar-day) {
	height: 30px;
	text-align: center;
}

:deep(.el-calendar-table td) {
	border-bottom: 0px solid #EBEEF5;
	border-right: 0px solid #EBEEF5;
}

:deep(.el-calendar-table tr td:first-child) {
	border-left: 0px solid #EBEEF5;
}

:deep(.el-calendar-table tr:first-child td) {
	border-top: 0px solid #EBEEF5;
}

:deep(.el-calendar__body) {
	border-top: 1px solid #EBEEF5;
	padding: 5px;

p {
	text-align: center;

i {
	content: "";
	display: inline-block;
	width: 6px;
	height: 6px;
	background-color: #D0333C;
	border-radius: 50%;
	text-align: center;
}

}
}
:deep(.el-calendar__header) {
	border-bottom: 0px solid #EBEEF5;

.el-calendar__title {
	display: none;
}

.el-calendar__button-group {
	margin-left: 10%;
}

}
:deep(.el-input__inner) {
	line-height: 28px;
	height: 28px;
	width: 100%;
}

:deep(.el-date-editor.el-input) {
	width: 30%;
	float: left;

.el-input__icon {
	line-height: 28px;
}

}
:deep(.el-input--suffix .el-input__inner) {
	padding-right: 0px;
}

:deep(.el-input__suffix) {
	display: none;
}

div:hover {
	color: #2c3e50;
}
</style>
