<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="createRecord">创建</el-button>
			</div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="关键词"></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="orderId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="订单编号" prop="orderCode" width="150" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="订单标题" prop="title" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="客户编号" prop="customerCode" width="150" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="客户名称" prop="cnName" width="150" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="付款方式" prop="payTypeName" width="100"></el-table-column>
				<el-table-column label="审批状态" prop="status" width="100">
					<template #default="scope">
						<el-tag type="primary" size="small" v-if="scope.row.status==='1'">已付款</el-tag>
						<el-tag type="danger" size="small" v-else-if="scope.row.status==='0'">未付款</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="付款日期" prop="payDay" width="150"></el-table-column>
				<el-table-column label="采购人" prop="linkManName" width="100"></el-table-column>
				<el-table-column label="联系电话" prop="tel" width="150"></el-table-column>
				<el-table-column label="业务员" prop="createUserName" width="100"></el-table-column>
				<el-table-column label="备注说明" prop="remark" width="500" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="220">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)">编辑</el-button>
							<el-button text type="primary" size="small" @click="setPayStatus(scope.row, scope.$index)" v-if="scope.row.status=='0'">收款</el-button>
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
	<recordDetails v-if="dialog.detailsSave" ref="leaActDialog" @closed="dialog.detailsSave=false"></recordDetails>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import saveDialog from './save'
import recordDetails from "./details";
export default {
	name: 'Crm Care Manage',
	components: {
		saveDialog,
		scSelectFilter,
		recordDetails
	},
	data() {
		return {
			dialog: {
				save: false,
				detailsSave:false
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
					title: "付款方式",
					key: "payType",
					multiple: false,
					options: [{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "付款状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					}, {
						value: '0',
						label: '未付款'
					}, {
						value: '1',
						label: '已付款'
					}],
				}
			],
			apiObj: this.$API.crm.crmOrder.getCrmOrderList,
			search: {
				date:'',
				careType:'',
				status:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getCrmDicByCode();
	},
	methods: {
		async getCrmDicByCode() {
			var res = await this.$API.crm.crmDic.getCrmDicByCode.get({code: 'payType'});
			if (res.code == 200) {
				this.filterData[1].options = this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//添加
		createRecord() {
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
				this.$refs.leaActDialog.open().setData(row)
			})
		},
		//删除
		async table_del(row) {
			var res = await this.$API.crm.crmOrder.deleteCrmOrderAndMx.post({orderId: row.orderId});
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success("删除成功")
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async setPayStatus(row)
		{
			var res = await this.$API.crm.crmOrder.updateCrmOrder.post({orderId: row.orderId,status:'1'});
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//搜索
		async upsearch() {
			this.$refs.table.upData(this.search)
		},
		filterChange(data) {
			this.search.date = data.date;
			this.search.payType = data.payType;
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
