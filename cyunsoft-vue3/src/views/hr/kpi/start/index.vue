<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel"> </div>
			<div class="right-panel">
				<el-form-item label="被考核人" style="padding-top: 20px;">
					<select-user-dialog v-model:accountId="search.userId" :mode="false"/>
				</el-form-item>
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="考核标题" clearable></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="recordId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="考核标题" prop="title" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="被考核人" prop="userName" width="150"></el-table-column>
				<el-table-column label="考核状态" prop="status" width="100">
					<template #default="scope">
						<el-tag type="success" size="small" v-if="scope.row.status==='1'">已考核</el-tag>
						<el-tag type="danger" size="small" v-else-if="scope.row.status=='0'">考核中</el-tag>
						<el-tag type="info" size="small" v-else>未知</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="开始时间" prop="beginTime" width="150"></el-table-column>
				<el-table-column label="结束时间" prop="endTime" width="150"></el-table-column>
				<el-table-column label="考核总分" prop="score" width="100">
					<template #default="scope">
						{{scope.row.score}}/分
					</template>
				</el-table-column>
				<el-table-column label="摘要" prop="remark" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="150">
					<template #default="scope">
						<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)" v-if="scope.row.status=='1'">查看</el-button>
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)" v-if="scope.row.status=='0'">考核</el-button>
						</el-button-group>
					</template>
				</el-table-column>
			</scTable>
		</el-main>
	</el-container>
	<kpi v-if="dialog.save" ref="kpiDialog" @success="handleSaveSuccess" @closed="dialog.save=false"></kpi>
	<recordDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></recordDetails>
</template>

<script>
import selectUserDialog from "@/views/module/selectUserDialog";
import scSelectFilter from '@/components/scSelectFilter'
import recordDetails from './details'
import kpi from './kpi'
export default {
	name: 'Hr Care Manage',
	components: {
		kpi,
		scSelectFilter,
		recordDetails,
		selectUserDialog
	},
	data() {
		return {
			dialog: {
				save: false,
				detailsSave:false,
			},
			apiObj: this.$API.hr.hrKpiPlan.getKpiPlanForUserList,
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
					title: "考核状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					},{
						value: '0',
						label: '考核中'
					},{
						value: '1',
						label: '已考核'
					}],
				}
			],
			search: {
				date:'',
				status:'',
				userId:'',
				keyword:'',
			}
		}
	},
	mounted() {
	},
	methods: {
		filterChange(data){
			this.search.date = data.date;
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
		},
		//编辑
		table_edit(row) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.kpiDialog.open().setData(row)
			})
		},
		table_show(row)
		{
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open().setData(row)
			})
		},
		//搜索
		async upsearch() {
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
