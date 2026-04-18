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
			<scTable ref="table" :apiObj="apiObj" row-key="processId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="任务标题" prop="title" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="原主办人" prop="typeName" width="150" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="开始时间" prop="beginTime" width="150"></el-table-column>
				<el-table-column label="结束时间" prop="endTime" width="150"></el-table-column>
				<el-table-column label="转办时间" prop="holderUserName" width="100"></el-table-column>
				<el-table-column label="任务摘要" prop="createTime" width="150"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="250">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							<el-button text type="primary" size="small" @click="revChangeUserProcess(scope.row, scope.$index)">接收</el-button>
							<el-button text type="primary" size="small" @click="unRevChangeUserProcess(scope.row, scope.$index)">拒收</el-button>
						</el-button-group>
					</template>
				</el-table-column>
			</scTable>
		</el-main>
	</el-container>
	<recordDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></recordDetails>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import recordDetails from '@/views/supervision/task/mytask/details'
export default {
	name: 'Supervision My Task Change Manage',
	components: {
		scSelectFilter,
		recordDetails
	},
	data() {
		return {
			dialog: {
				detailsSave:false,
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
					title: "事件类型",
					key: "eventType",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				}],
			apiObj: this.$API.supervision.supervisionProcess.getSupervisionProcessForChangeList,
			search: {
				date:'',
				eventType:'',
				status:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getSupervisionConfigForSelect();
	},
	methods: {
		async getSupervisionConfigForSelect()
		{
			var res = await this.$API.supervision.supervisionConfig.getSupervisionConfigForSelect.get();
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//编辑
		async revChangeUserProcess(row) {
			var res = await this.$API.supervision.supervisionProcess.revChangeUserProcess.post({processId:row.processId,passStatus:"1"});
			if (res.code == 200) {
				this.$refs.table.refresh()
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async unRevChangeUserProcess(row) {
			var res = await this.$API.supervision.supervisionProcess.revChangeUserProcess.post({processId:row.processId,passStatus:"2"});
			if (res.code == 200) {
				this.$refs.table.refresh()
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
			this.search.date = data.date;
			this.search.eventType = data.eventType;
			this.$refs.table.upData(this.search)
		},
		//本地更新数据
		handleSaveSuccess() {
			this.$refs.table.refresh()
		}
	}
}
</script>

<style>
</style>
