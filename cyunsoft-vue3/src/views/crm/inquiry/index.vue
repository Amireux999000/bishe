<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="sendInquiry">录入询价</el-button>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
			</div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="标题 / 摘要"></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="inquiryId" @selection-change="selectionChange" stripe remoteSort remoteFilter>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="询价单号" prop="inquiryCode" width="150" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="询价标题" prop="title" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="客户名称" prop="cnName" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="联系人" prop="linkMan" width="100"></el-table-column>
				<el-table-column label="联系电话" prop="tel" width="150"></el-table-column>
				<el-table-column label="客户性质" prop="customerNature" width="100">
					<template #default="scope">
						<el-tag type="success" size="small" v-if="scope.row.customerNature==='0'">合作伙伴</el-tag>
						<el-tag type="danger" size="small" v-else-if="scope.row.customerNature==='1'">终端用户</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="状态" prop="status" width="100">
					<template #default="scope">
						<el-switch v-model="scope.row.status" @change="changeSwitch($event, scope.row)" :loading="scope.row.$switch_status" active-value="1" inactive-value="0"></el-switch>
					</template>
				</el-table-column>
				<el-table-column label="报价截止" prop="endTime" width="100"></el-table-column>
				<el-table-column label="相关附件" prop="attachId" width="200">
					<template #default="scope">
						<attach-menu :attachIds="scope.row.attachId" :roleFlag="1" :preview="true"></attach-menu>
					</template>
				</el-table-column>
				<el-table-column label="创建时间" prop="createTime" width="150"></el-table-column>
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
	<recordDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></recordDetails>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import recordDetails from './details'
import saveDialog from './save'
import AttachMenu from '@/views/module/attachMenu'
export default {
	name: 'Crm Contract Manage',
	components: {
		saveDialog,
		scSelectFilter,
		recordDetails,
		AttachMenu
	},
	data() {
		return {
			dialog: {
				save: false,
				detailsSave:false
			},
			filterData: [
				{
					title: "报价时间",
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
					title: "客户性质",
					key: "customerNature",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					},{
						value: '0',
						label: '合作伙伴'
					},{
						value: '1',
						label: '终端用户'
					}]
				},
				{
					title: "价单状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					},{
						value: '0',
						label: '进行中'
					},{
						value: '1',
						label: '终止'
					},{
						value: '2',
						label: '完成'
					}],
				}
			],
			apiObj: this.$API.crm.crmInquiry.getCrmInquiryList,
			selection: [],
			search: {
				date:'',
				customerNature:'',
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
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open('edit').setData(row)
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
			var reqData = {inquiryId: row.inquiryId}
			var res = await this.$API.crm.crmInquiry.deleteCrmInquiry.post(reqData);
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
				var inquiryIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					inquiryIdArr.push(this.selection[i].inquiryId);
				}
				const loading = this.$loading();
				var res = await this.$API.crm.crmInquiry.deleteCrmInquiryByIds.post({ids: inquiryIdArr});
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
		sendInquiry()
		{
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open()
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
		filterChange(data){
			this.search.date = data.date;
			this.search.customerNature = data.customerNature;
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
		},
		//本地更新数据
		handleSaveSuccess() {
			this.$refs.table.refresh()
		},
		async changeSwitch(val, row) {
			row.status = row.status == '1' ? '0' : '1'
			row.$switch_status = true;
			delete row.$switch_status;
			row.status = val;
			var res = await this.$API.crm.crmInquiry.updateInquiry.post({inquiryId: row.inquiryId, status: row.status});
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
	}
}
</script>

<style>
</style>
