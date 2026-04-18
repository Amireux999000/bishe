<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="createBorrowing">出借</el-button>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
			</div>
			<div class="left-panel"> </div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="标题、流程名称" clearable></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="recordId" @selection-change="selectionChange" stripe remoteSort remoteFilter>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="借方单位" prop="orgName" width="100" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="证照名称" prop="licName" width="150" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="生效日期" prop="beginTime" width="150"></el-table-column>
				<el-table-column label="终止日期" prop="endTime" width="150"></el-table-column>
				<el-table-column label="出借流程" prop="flowTitle" width="300" :show-overflow-tooltip="true">
					<template #default="scope">
						<a style="cursor: pointer;color: #409EFF" @click="readBpmDetails(scope.row,scope.$index)">{{scope.row.flowTitle}}</a>
					</template>
				</el-table-column>
				<el-table-column label="出借状态" prop="status" width="100">
					<template #default="scope">
						<el-button type="primary" size="small" v-if="scope.row.status==='0'">审批中</el-button>
						<el-button type="success" size="small" v-if="scope.row.status==='1'">审批通过</el-button>
						<el-button type="danger" size="small" v-if="scope.row.status==='2'">审批不通过</el-button>
						<el-button type="warning" size="small" v-if="scope.row.status==='3'">已归还</el-button>
						<el-button type="info" size="small" v-else>未知</el-button>
					</template>
				</el-table-column>
				<el-table-column label="备注说明" prop="remark" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="170">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)">还证</el-button>
							<el-popconfirm title="确定删除吗？" @confirm="table_del(scope.row, scope.$index)">
								<template #reference>
									<el-button text type="primary" size="small">删除</el-button>
								</template>
							</el-popconfirm>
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
import recordDetails from './details'
import saveDialog from './save'
export default {
	name: 'Licence Borrowing Manage',
	components: {
		saveDialog,
		scSelectFilter,
		recordDetails,
	},
	data() {
		return {
			dialog: {
				save: false,
				detailsSave:false,
			},
			filterData: [
				{
					title: "出借日期",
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
							label: "一周内",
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
					title: "证照类型",
					key: "licType",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "是否归还",
					key: "status",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					},{
						label: "审批中",
						value: "0"
					},{
						label: "审批通过",
						value: "1"
					},{
						label: "审批不通过",
						value: "2"
					},{
						label: "已归还",
						value: "3"
					}]
				}
			],

			apiObj: this.$API.office.licenceBorrowing.getLicenceBorrowingList,
			selection: [],
			search: {
				date:'',
				licType:'',
				status:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getLicenceTypeList();
	},
	methods: {
		readBpmDetails(row,index)
		{
			this.$nextTick(() => {
				this.$router.replace({
					path: '/doc/handle/read',
					query: {
						runId: row.runId
					}
				})
			})
		},
		async getLicenceTypeList()
		{
			var res = await this.$API.office.licenceType.getLicenceTypeList.get();
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.licType = data.licType;
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
		},
		//添加
		createBorrowing() {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open()
			})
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
		//删除
		async table_del(row) {
			var res = await this.$API.office.licenceBorrowing.deleteLicenceBorrowing.post({recordId: row.recordId});
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success("删除成功")
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//批量删除
		async batch_del() {
			await this.$confirm(`确定删除选中的 ${this.selection.length} 项吗？`, '提示', {
				type: 'warning'
			}).then(async () => {
				var recordIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					recordIdArr.push(this.selection[i].recordId);
				}
				const loading = this.$loading();
				var res = await this.$API.office.licenceBorrowing.deleteLicenceBorrowingByIds.post({ids:recordIdArr});
				if (res.code == 200) {
					this.$refs.table.refresh()
					this.$message.success(res.message)
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
				loading.close();
			}).catch(() => {

			})
		},
		//表格选择后回调事件
		selectionChange(selection) {
			this.selection = selection;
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
