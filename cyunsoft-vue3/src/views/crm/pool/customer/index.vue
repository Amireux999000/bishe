<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="createCustomer">创建客户</el-button>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
			</div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="客户名称"></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="customerId" @selection-change="selectionChange" stripe remoteSort remoteFilter>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="客户编号" prop="customerCode" width="150"></el-table-column>
				<el-table-column label="客户名称" prop="cnName" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="所属行业" prop="industryName" width="100" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="合作意向" prop="intention" width="150">
					<template #default="scope">
						<el-tag type="success" v-if="scope.row.intention=='1'">强烈</el-tag>
						<el-tag type="warning" v-else-if="scope.row.intention=='2'">一般</el-tag>
						<el-tag type="info" v-else>暂无可能</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="客户等级" prop="levelName" width="150"></el-table-column>
				<el-table-column label="当前阶段" prop="selStageName" width="100"></el-table-column>
				<el-table-column label="跟进人" prop="userName" width="100"></el-table-column>
				<el-table-column label="需求产品" prop="focusProductName" width="200" show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="企业法人" prop="legalPerson" width="100"></el-table-column>
				<el-table-column label="企业电话" prop="tel" width="150"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="210">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)">编辑</el-button>
							<el-button text type="primary" size="small" @click="distribution(scope.row, scope.$index)">分配</el-button>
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
	<record-details v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></record-details>
	<select-user-dialog v-model:accountId="form.keepUser" ref="selectUserDialog" :is-not-show-btn="true" :mode="false" @success="updateCustomer"/>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import recordDetails from './details'
import saveDialog from './save'
import selectUserDialog from "@/views/module/selectUserDialog";
export default {
	name: 'Customer Pool Manage',
	components: {
		saveDialog,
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
			form:{
				customerId:"",
				keepUser:"",
			},
			filterData: [
				{
					title: "所属行业",
					key: "industry",
					multiple: false,
					options: [{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "企业类型",
					key: "customerType",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "客户等级:",
					key: "crmLevel",
					multiple: false,
					options: [{
						label: "全部",
						value: ""
					}],
				},
				{
					title: "合作意向:",
					key: "intention",
					multiple: false,
					options: [{
						label: "全部",
						value: ""
					},
						{
							label: "强烈",
							value: "1"
						},
						{
							label: "一般",
							value: "2"
						},
						{
							label: "暂无可能",
							value: "0"
						}],
				},
				{
					title: "分配状态:",
					key: "status",
					multiple: false,
					options: [{
						label: "全部",
						value: ""
					},
						{
							label: "未分配",
							value: "1"
						},
						{
							label: "已分配",
							value: "2"
						}],
				},
			],
			apiObj: this.$API.crm.crmCustomer.getAllCrmCustomerList,
			selection: [],
			search: {
				industry:'',
				customerType:'',
				crmLevel:'',
				intention:'',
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
			var res = await this.$API.crm.crmDic.getCrmDicByCode.get({code:'industryType'});
			if (res.code == 200) {
				this.filterData[0].options=this.filterData[0].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
			res = await this.$API.crm.crmDic.getCrmDicByCode.get({code:'customerType'});
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
			res = await this.$API.crm.crmDic.getCrmDicByCode.get({code:'levelType'});
			if (res.code == 200) {
				this.filterData[2].options=this.filterData[2].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//添加
		createCustomer() {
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
		distribution(row)
		{
			this.form.customerId = row.customerId;
			this.form.keepUser=row.keepUser;
			this.$nextTick(() => {
				this.$refs.selectUserDialog.selectOrgUser();
			})
		},
		//查看
		table_show(row) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open("setting").setData(row)
			})
		},
		//删除
		async table_del(row) {
			var reqData = {customerId: row.customerId}
			var res = await this.$API.crm.crmCustomer.deleteCrmCustomer.post(reqData);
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
			}).then(async() => {
				var customerIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					customerIdArr.push(this.selection[i].customerId);
				}
				const loading = this.$loading();
				var res = await this.$API.crm.crmCustomer.deleteCrmCustomerByIds.post({ids: customerIdArr});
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
		async updateCustomer(){
			var res = await this.$API.crm.crmCustomer.updateCrmCustomer.post(this.form);
			if (res.code == 200) {
				this.$refs.table.refresh()
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//表格选择后回调事件
		selectionChange(selection) {
			this.selection = selection;
		},
		//搜索
		async upsearch() {
			this.$refs.table.upData(this.search)
		},
		filterChange(data){
			this.search.industry = data.industry;
			this.search.customerType = data.customerType;
			this.search.crmLevel = data.crmLevel;
			this.search.intention = data.intention;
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
