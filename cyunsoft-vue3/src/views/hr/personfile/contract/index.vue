<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="createContract">创建</el-button>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
				<sc-upload-file :apiObj="this.$API.hr.hrContract.importHrContract" v-model="fileList" :limit="1" accept=".xlsx" style="margin:0px 10px 0px 10px;"
								:on-success="handleSaveSuccess"
								:show-file-list="false">
					<el-button type="warning" icon="sc-icon-upload">导入</el-button>
				</sc-upload-file>
			</div>
			<div class="left-panel"> </div>
			<div class="right-panel">
				<el-form-item label="签约人" style="padding-top: 20px;">
					<select-hr-user-dialog v-model:userId="search.userId" :mode="false"/>
				</el-form-item>
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="签约单位" clearable></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="contractId" @selection-change="selectionChange" stripe remoteSort remoteFilter>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="雇佣者" prop="userName" width="100"></el-table-column>
				<el-table-column label="签约公司" prop="enterprise" width="400" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="合同类型" prop="contractTypeName" width="100"></el-table-column>
				<el-table-column label="合同期限属性" prop="specializationTypeName" width="100"></el-table-column>
				<el-table-column label="签订日期" prop="signTime" width="100"></el-table-column>
				<el-table-column label="生效日期" prop="startTime" width="150"></el-table-column>
				<el-table-column label="终止日期" prop="endTime" width="100"></el-table-column>
				<el-table-column label="应聘岗位" prop="workJobName" width="100"></el-table-column>
				<el-table-column label="签约方式" prop="signTypeName" width="100"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="170">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)">编辑</el-button>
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
	<contractDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></contractDetails>
</template>

<script>
import selectHrUserDialog from "@/views/module/selectHrUserDialog";
import scSelectFilter from '@/components/scSelectFilter'
import contractDetails from './details'
import saveDialog from './save'
export default {
	name: 'Contract Manage',
	components: {
		saveDialog,
		scSelectFilter,
		contractDetails,
		selectHrUserDialog
	},
	data() {
		return {
			dialog: {
				save: false,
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
					title: "合同类型",
					key: "contractType",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				}
			],
			fileList:[],
			apiObj: this.$API.hr.hrContract.getHrContractList,
			selection: [],
			search: {
				userId:'',
				date:'',
				contractType:'',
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
			var res = await this.$API.hr.hrDic.getHrDicByCode.get({code:'contractType'});
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.contractType = data.contractType;
			this.$refs.table.upData(this.search)
		},
		//添加
		createContract() {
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
				this.$refs.detailsDialog.open().setData(row)
			})
		},
		//删除
		async table_del(row) {
			var reqData = {contractId: row.contractId}
			var res = await this.$API.hr.hrContract.deleteHrContract.post(reqData);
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
				var contractIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					contractIdArr.push(this.selection[i].contractId);
				}
				const loading = this.$loading();
				var res = await this.$API.hr.hrContract.deleteHrContractByIds.post({ids:contractIdArr});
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
