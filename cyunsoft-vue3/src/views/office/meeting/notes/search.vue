<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
			</div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="标题 / 摘要"></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="notesId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="会议主题" prop="notesTitle" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="纪要标题" prop="subject" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="会议主持" prop="chairName" width="100"></el-table-column>
				<el-table-column label="会议地点" prop="roomName" width="150"></el-table-column>
				<el-table-column label="创建时间" prop="createTime" width="150"></el-table-column>
				<el-table-column label="记要人" prop="createUserName" width="100"></el-table-column>
				<el-table-column label="纪要附件" prop="attachId" width="300">
					<template #default="scope">
						<attach-menu :attachIds="scope.row.attachId" :roleFlag="scope.row.attachRole" :preview="true" ></attach-menu>
					</template>
				</el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="100">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
						</el-button-group>
					</template>
				</el-table-column>
			</scTable>
		</el-main>
	</el-container>
	<notes-details v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></notes-details>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import AttachMenu from '@/views/module/attachMenu'
import NotesDetails from "@/views/office/meeting/notes/notesDetails";
export default {
	name: 'Meeting Notes Search',
	components: {
		NotesDetails,
		scSelectFilter,
		AttachMenu
	},
	data() {
		return {
			dialog: {
				save: false,
				detailsSave:false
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
				},
				{
					title: "会议类型",
					key: "meetingType",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					}]
				}
			],
			apiObj: this.$API.office.meeting.queryMeetingNotesList,
			search: {
				meetingType:'',
				date:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getSysDicByCode();
	},
	methods: {
		async getSysDicByCode()
		{
			var res = await this.$API.system.sysDic.getSysDicByCode.get({code:'meetingType'});
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//查看
		table_show(row) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open().setData(row)
			})
		},
		//搜索
		async upsearch() {
			this.$refs.table.upData(this.search)
		},
		filterChange(data){
			this.search.meetingType= data.meetingType
			this.search.date = data.date
			this.$refs.table.upData(this.search)
		},
	}
}
</script>

<style>
</style>
