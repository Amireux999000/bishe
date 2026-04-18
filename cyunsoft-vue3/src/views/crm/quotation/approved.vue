<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel"></div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="编号" clearable></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="quotationId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="报价单号" prop="quotationCode" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="报价单标题" prop="title" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="审批状态" prop="status" width="100">
					<template #default="scope">
						<el-tag type="primary" size="small" v-if="scope.row.status==='0'">审批中</el-tag>
						<el-tag type="success" size="small" v-else-if="scope.row.status==='1'">已通过</el-tag>
						<el-tag type="info" size="small" v-else-if="scope.row.status==='2'">未通过</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="对应询价单" prop="inquiryTitle" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="截止日期" prop="closeTime" width="100"></el-table-column>
				<el-table-column label="税费" prop="tax" width="100"></el-table-column>
				<el-table-column label="总价" prop="totalPrice" width="100"></el-table-column>
				<el-table-column label="备注说明" prop="remark" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="120">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)" v-if="scope.row.status=='0'">审批</el-button>
						</el-button-group>
					</template>
				</el-table-column>
			</scTable>
		</el-main>
	</el-container>
	<recordDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></recordDetails>
</template>

<script>
import recordDetails from './details'
import scSelectFilter from '@/components/scSelectFilter'

export default {
	name: 'Crm Quotation Approved',
	components: {
		scSelectFilter,
		recordDetails
	},
	data() {
		return {
			dialog: {
				detailsSave: false,
			},
			filterData: [
				{
					title: "审批状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					}, {
						value: '0',
						label: '审批中'
					}, {
						value: '1',
						label: '已通过'
					}, {
						value: '2',
						label: '未通过'
					}],
				}
			],
			apiObj: this.$API.crm.crmQuotation.getMyApprovedList,
			search: {
				keyword: null
			}
		}
	},
	mounted() {
	},
	methods: {
		filterChange(data) {
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
		},
		//编辑
		table_edit(row) {
			this.$confirm('请您审批是否通过?', '提示', {
				distinguishCancelAndClose: true,
				confirmButtonText: '通过',
				cancelButtonText: '不通过',
				type: 'warning'
			}).then(async () => {
				var res = await this.$API.crm.crmQuotation.approvedCrmQuotation.post({quotationId: row.quotationId, status: "1"});
				if (res.code == 200) {
					this.$refs.table.refresh()
					this.$message.success(res.message)
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
			}).catch(async (action) => {
				if (action === 'cancel') {
					var res = await this.$API.crm.crmQuotation.approvedCrmQuotation.post({quotationId: row.quotationId, status: "2"});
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
