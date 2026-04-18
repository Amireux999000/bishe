<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
			</div>
			<div class="right-panel">
				<el-form-item label="牵头人" style="padding-top: 20px;">
					<select-user-dialog v-model:accountId="search.handedUser" :mode="false"/>
				</el-form-item>
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="标题 / 摘要"></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="supervisionId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="督查督办标题" prop="title" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="事件类型" prop="typeName" width="150" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="督查领导" prop="leadUserName" width="100"></el-table-column>
				<el-table-column label="状态" prop="status" width="100">
					<template #default="scope">
						<el-tag v-if="scope.row.status=='0'">进行中</el-tag>
						<el-tag v-if="scope.row.status=='1'" type="warning">延期中</el-tag>
						<el-tag v-if="scope.row.status=='2'" type="success">已完成</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="牵头人" prop="handedUserName" width="100"></el-table-column>
				<el-table-column label="开始时间" prop="beginTime" width="150"></el-table-column>
				<el-table-column label="结束时间" prop="endTime" width="150"></el-table-column>
				<el-table-column label="完成时间" prop="finishTime" width="150"></el-table-column>
				<el-table-column label="任务摘要" prop="subheading" width="200" :show-overflow-tooltip="true">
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
	<recordDetails v-if="dialog.detailsSave" ref="recordDialog" @closed="dialog.detailsSave=false"></recordDetails>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import selectUserDialog from "@/views/module/selectUserDialog";
import recordDetails from "@/views/supervision/enter/details";
export default {
	name: 'Supervision Search',
	components: {
		scSelectFilter,
		selectUserDialog,
		recordDetails,
	},
	data() {
		return {
			dialog: {
				save: false,
				detailsSave: false,
				finish:false
			},
			filterData: [
				{
					title: "行程范围",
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
							label: "明日",
							value: "2"
						},
						{
							label: "一周后",
							value: "3"
						},
						{
							label: "一月内",
							value: "4"
						},
						{
							label: "一月后",
							value: "5"
						}
					]
				},
				{
					title: "督查类型",
					key: "eventType",
					multiple: false,
					options: [{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "事件状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					}, {
						value: '0',
						label: '进行中'
					}, {
						value: '1',
						label: '延期中'
					}, {
						value: '2',
						label: '已完成'
					}],
				}
			],
			apiObj: this.$API.supervision.supervision.getLeadManageSupervisionList,
			selection: [],
			search: {
				date: '',
				eventType: '',
				status: '',
				handedUser: '',
				keyword: null
			}
		}
	},
	mounted() {
		this.getSupervisionConfigForSelect();
	},
	methods: {
		async getSupervisionConfigForSelect() {
			var res = await this.$API.supervision.supervisionConfig.getSupervisionConfigForSelect.get();
			if (res.code == 200) {
				this.filterData[1].options = this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//查看
		table_show(row) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.recordDialog.open().setData(row)
			})
		},
		//搜索
		async upsearch() {
			this.$refs.table.upData(this.search)
		},
		filterChange(data) {
			this.search.date = data.date;
			this.search.eventType = data.eventType;
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
		},
		//本地更新数据
		handleSaveSuccess() {
			this.$refs.table.refresh()
		},
	}
}
</script>

<style>
</style>
