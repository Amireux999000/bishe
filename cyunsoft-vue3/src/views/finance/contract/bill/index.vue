<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="createBill">创建</el-button>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
			</div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="发票编号 / 合同名称 "></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="payableId" @selection-change="selectionChange" stripe remoteSort remoteFilter>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="发票编号" prop="billCode" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="合同名称" prop="title" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="发票类型" prop="billTypeName" width="150"></el-table-column>
				<el-table-column label="票据事件" prop="isOpen" width="100">
					<template #default="scope">
						<el-tag type="danger" effect="dark" v-if="scope.row.isOpen =='1'">开票</el-tag>
						<el-tag type="success" effect="dark" v-if="scope.row.isOpen=='2'">收票</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="开票金额" prop="total" width="100">
					<template #default="scope">
						{{scope.row.total}}/元
					</template>
				</el-table-column>
				<el-table-column label="开票日期" prop="billTime" width="100"></el-table-column>
				<el-table-column label="发票状态" prop="status" width="100">
					<template #default="scope">
						<el-tag type="success" effect="dark" v-if="scope.row.status =='1'">有效</el-tag>
						<el-tag type="danger" effect="dark" v-if="scope.row.status=='0'">作废</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="210">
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
	<billdetails v-if="dialog.detailsSave" ref="saveDetailsDialog" @closed="dialog.detailsSave=false"></billdetails>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import billdetails from './billdetails'
import saveDialog from './save'

export default {
	name: 'Contract Bill Manage',
	components: {
		saveDialog,
		scSelectFilter,
		billdetails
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
					title:"发票类型",
					key: "billType",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					}]
				},
				{
					title: "开票事件",
					key: "isOpen",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					}, {
						value: '1',
						label: '开发票'
					}, {
						value: '2',
						label: '收发票'
					}],
				},
				{
					title: "开票状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					}, {
						value: '1',
						label: '有效'
					}, {
						value: '2',
						label: '作废'
					}],
				}
			],
			apiObj: this.$API.finance.contract.getContractBillList,
			selection: [],
			search: {
				date: '',
				billType: '',
				isOpen: '',
				status:'',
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
			var res = await this.$API.system.sysDic.getSysDicByCode.get({code:'billType'});
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//添加
		createBill() {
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
				this.$refs.saveDetailsDialog.open().setData(row)
			})
		},
		//删除
		async table_del(row) {
			var reqData = {billId: row.billId}
			var res = await this.$API.finance.contract.deleteContractBill.post(reqData);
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
				var billIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					billIdArr.push(this.selection[i].billId);
				}
				const loading = this.$loading();
				var res = await this.$API.finance.contract.deleteContractBillByIds.post({ids: billIdArr});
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
		filterChange(data) {
			this.search.date = data.date;
			this.search.billType = data.billType;
			this.search.isOpen = data.isOpen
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
