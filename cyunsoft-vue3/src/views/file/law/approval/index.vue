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
					<el-input v-model="search.keyword" placeholder="标题 / 摘要" clearable></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="recordId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="制度标题" prop="title" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="制度摘要" prop="subheading" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="制度分类" prop="sortName" width="100"></el-table-column>
				<el-table-column label="版本" prop="version" width="100"></el-table-column>
				<el-table-column label="状态" prop="status" width="100">
					<template #default="scope">
						<el-tag v-if="scope.row.status==0" type="primary">审批中</el-tag>
						<el-tag v-else-if="scope.row.status==1" type="success">通过</el-tag>
						<el-tag v-else-if="scope.row.status==2" type="danger">未通过</el-tag>
						<el-tag v-else type="info">未知</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="相关附件" prop="attachId" width="200" :show-overflow-tooltip="true">
					<template #default="scope">
						<attach-menu :attachIds="scope.row.attachId" :roleFlag="4" :preview="true"></attach-menu>
					</template>
				</el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="210">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)" v-if="scope.row.status=='0'">审批</el-button>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
						</el-button-group>
					</template>
				</el-table-column>
			</scTable>
		</el-main>
	</el-container>
	<record-details v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></record-details>
</template>

<script>
import recordDetails from '../send/recorddetails'
import scSelectFilter from '@/components/scSelectFilter'
import AttachMenu from "@/views/module/attachMenu.vue";
export default {
	name: 'File Law Approval',
	components: {
		AttachMenu,
		recordDetails,
		scSelectFilter
	},
	data() {
		return {
			fileList:[],
			dialog: {
				detailsSave: false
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
					title: "制度状态",
					key: "status",
					multiple: false,
					options: [
						{
							label: "全部",
							value: ""
						},
						{
							label: "审批中",
							value: "0"
						},
						{
							label: "审批通过",
							value: "1"
						},
						{
							label: "审批未通过",
							value: "2"
						}
					]
				}
			],

			apiObj: this.$API.file.fileLaw.getFileLawRecordListForApproval,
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
		filterChange(data){
			this.search.date = data.date;
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
		},
		//编辑
		table_edit(row) {
			this.$confirm('请您审批是否通过?', '提示', {
				distinguishCancelAndClose:true,
				confirmButtonText: '通过',
				cancelButtonText: '不通过',
				type: 'warning'
			}).then(async () => {
				var res = await this.$API.file.fileLaw.setFileLawRecordStatus.post({recordId: row.recordId, status: "1"});
				if (res.code == 200) {
					this.$refs.table.refresh()
					this.$message.success(res.message)
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
			}).catch(async (action) => {
				if(action === 'cancel')
				{
					var res = await this.$API.file.fileLaw.setFileLawRecordStatus.post({recordId: row.recordId, status: "2"});
					if (res.code == 200) {
						this.$refs.table.refresh()
						this.$message.success(res.message)
					} else {
						this.$alert(res.message, "提示", {type: 'error'})
					}
				}
			});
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
		//本地更新数据
		handleSaveSuccess() {
			this.$refs.table.refresh()
		}
	}
}
</script>

<style>
</style>
