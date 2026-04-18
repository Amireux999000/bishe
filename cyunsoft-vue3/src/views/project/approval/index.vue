<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
			</div>
			<div class="left-panel"> </div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="项目名称" clearable></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="proId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="项目编号" prop="proCode" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="项目名称" prop="title" width="400" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="项目分类" prop="sortName" width="100"></el-table-column>
				<el-table-column label="项目等级" prop="proLevelName" width="100"></el-table-column>
				<el-table-column label="审批状态" prop="status" width="100">
					<template #default="scope">
						<el-tag type="warning" effect="dark" v-if="scope.row.status=='2'">审批中</el-tag>
						<el-tag type="success" effect="dark" v-if="scope.row.status=='3'">通过</el-tag>
						<el-tag type="info" effect="dark" v-if="scope.row.status=='1'">驳回</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="开始时间" prop="beginTime" width="150"></el-table-column>
				<el-table-column label="结束时间" prop="endTime" width="100"></el-table-column>
				<el-table-column label="项目经理" prop="managerUserName" width="100"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="170">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)" v-if="scope.row.status=='2'">审批</el-button>
						</el-button-group>
					</template>
				</el-table-column>
			</scTable>
		</el-main>
	</el-container>
	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSaveSuccess" @closed="dialog.save=false"></save-dialog>
	<recordDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></recordDetails>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import recordDetails from '@/views/project/initiation/details'
import saveDialog from './save'
export default {
	name: 'Project Approval Manage',
	components: {
		scSelectFilter,
		recordDetails,
		saveDialog
	},
	data() {
		return {
			dialog: {
				save: false,
				detailsSave:false,
			},
			filterData: [
				{
					title: "项目日期",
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
					title: "项目类型",
					key: "proSort",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "项目等级",
					key: "proLevel",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				}, {
					title: "审批状态",
					key: "status",
					multiple: false,
					options: [
						{
							label: "全部",
							value: ""
						},
						{
							label: "审批中",
							value: "2"
						},
						{
							label: "通过",
							value: "3"
						},
						{
							label: "驳回",
							value: "1"
						}]
				}],
			apiObj: this.$API.project.proRecord.getProRecordListForApproval,
			search: {
				date:'',
				proSort:"",
				proLevel:'',
				status:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getProSort();
	},
	methods: {
		async getProSort()
		{
			var res = await this.$API.project.proSort.getProSort.get();
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
			res = await this.$API.project.proDic.getProDicByCode.get({code:'proLevel'});
			if (res.code == 200) {
				this.filterData[2].options=this.filterData[2].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.proSort = data.proSort;
			this.search.proLevel = data.proLevel;
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
		},
		//编辑
		table_edit(row) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open('edit').setData(row)
			})
		},
		//查看
		table_show(row) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open('setting').setData(row)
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
