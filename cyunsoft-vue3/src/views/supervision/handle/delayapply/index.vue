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
				<el-table-column label="原定日期" prop="endTime" width="150"></el-table-column>
				<el-table-column label="延期时间" prop="delayTime" width="150"></el-table-column>
				<el-table-column label="申请人" prop="createUserName" width="100"></el-table-column>
				<el-table-column label="审批状态" prop="passStatus" width="100">
					<template #default="scope">
						<el-tag v-if="scope.row.passStatus=='0'">审批中</el-tag>
						<el-tag v-if="scope.row.passStatus=='1'" type="warning">已通过</el-tag>
						<el-tag v-if="scope.row.passStatus=='2'" type="success">未通过</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="延期原因" prop="content" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="250">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)">审批</el-button>
						</el-button-group>
					</template>
				</el-table-column>
			</scTable>
		</el-main>
	</el-container>
	<approvedDialog v-if="dialog.approvedSave" ref="approvedDialog" @success="handleSaveSuccess" @closed="dialog.approvedSave=false"></approvedDialog>
	<recordDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></recordDetails>
</template>

<script>
import recordDetails from './details'
import approvedDialog from './approved'
import scSelectFilter from '@/components/scSelectFilter'
export default {
	name: 'Supervision Delay Apply Manage',
	components: {
		scSelectFilter,
		approvedDialog,
		recordDetails
	},
	data() {
		return {
			dialog: {
				save: false,
				approvedSave:false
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
					title: "审批状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					},{
						value: '0',
						label: '审批中'
					},{
						value: '1',
						label: '已通过'
					},{
						value: '2',
						label: '未通过'
					}],
				}
			],
			apiObj: this.$API.supervision.supervisionDelay.getDelayApplyList,
			search: {
				date:'',
				status:'',
				keyword: null
			}
		}
	},
	mounted() {
	},
	methods: {
		//编辑
		table_edit(row) {
			this.dialog.approvedSave = true
			this.$nextTick(() => {
				this.$refs.approvedDialog.open().setData(row)
			})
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
			this.search.status = data.status;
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
