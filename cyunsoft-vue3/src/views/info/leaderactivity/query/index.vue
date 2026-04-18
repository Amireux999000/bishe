<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
			</div>
			<div class="right-panel">
				<el-form-item label="领导" style="padding-top: 20px;">
					<select-user-dialog v-model:accountId="search.leader" :mode="false"/>
				</el-form-item>
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="标题 / 摘要"></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="recordId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="领导姓名" prop="leaderUserName" width="140">
					<template #default="scope">
						<el-avatar :src="scope.row.avatar" size="small"></el-avatar>
						<div style="margin-left: 10px;display: inline-block;position: absolute;">{{scope.row.leaderUserName}}</div>
					</template>
				</el-table-column>
				<el-table-column label="行程标题" prop="title" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="行程类型" prop="ledActTypeName" width="100"></el-table-column>
				<el-table-column label="开始时间" prop="beginTime" width="150"></el-table-column>
				<el-table-column label="结束时间" prop="endTime" width="150"></el-table-column>
				<el-table-column label="行程说明" prop="remark" width="500" :show-overflow-tooltip="true"></el-table-column>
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
	<lead-act-details v-if="dialog.save" ref="leaActDialog" @closed="dialog.save=false"></lead-act-details>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import selectUserDialog from "@/views/module/selectUserDialog";
import leadActDetails from "@/views/info/leaderactivity/leadActDetails";

export default {
	name: 'Leader Activity Query',
	components: {
		leadActDetails,
		scSelectFilter,
		selectUserDialog
	},
	data() {
		return {
			dialog: {
				save: false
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
					title: "行程类型",
					key: "ledActType",
					multiple: false,
					options: [{
						label: "全部",
						value: ""
					}]
				}],
			apiObj: this.$API.info.leadActivity.getLeadActivityQueryList,
			selection: [],
			search: {
				leader: '',
				keyword: null
			}
		}
	},
	mounted() {
		this.getSysDicByCode();
	},
	methods: {
		async getSysDicByCode() {
			var res = await this.$API.system.sysDic.getSysDicByCode.get({code: 'ledActType'});
			if (res.code == 200) {
				this.filterData[1].options = this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		table_show(row) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.leaActDialog.open().setData(row)
			})
		},
		//搜索
		async upsearch() {
			this.$refs.table.upData(this.search)
		},
		filterChange(data) {
			this.$refs.table.upData(data)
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
