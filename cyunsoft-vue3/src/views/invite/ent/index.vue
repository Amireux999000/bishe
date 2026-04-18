<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="createEnt">创建</el-button>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
			</div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="名称 / 编码"></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="entId" @selection-change="selectionChange" stripe remoteSort remoteFilter>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="企业编码" prop="codeNo" width="150" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="企业名称" prop="name" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="企业法人" prop="legalPerson" width="100"></el-table-column>
				<el-table-column label="信用代码" prop="creditCode" width="300"></el-table-column>
				<el-table-column label="企业类型" prop="entTypeName" width="100"></el-table-column>
				<el-table-column label="企业规模" prop="enterpriseSizeName" width="100"></el-table-column>
				<el-table-column label="信用等级" prop="creditRatingName" width="100"></el-table-column>
				<el-table-column label="供应商等级" prop="levelName" width="100"></el-table-column>
				<el-table-column label="联系人" prop="linkMan" width="100"></el-table-column>
				<el-table-column label="联系电话" prop="linkTel" width="100"></el-table-column>
				<el-table-column label="创建时间" prop="createTime" width="150"></el-table-column>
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
	<recordDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></recordDetails>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter/index.vue'
import recordDetails from './details.vue'
import saveDialog from './save.vue'
export default {
	name: 'Invite Ent',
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
					title: "企业类型",
					key: "entType",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "企业规模",
					key: "enterpriseSize",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "信用等级",
					key: "creditRating",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "供应商等级",
					key: "entLevel",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "企业状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					},{
						value: '0',
						label: '白名单'
					},{
						value: '1',
						label: '黑名单'
					}],
				}
			],
			apiObj: this.$API.invite.inviteEnt.getInviteEntList,
			selection: [],
			search: {
				entType:'',
				enterpriseSize:'',
				creditRating:'',
				entLevel:'',
				status:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getEntType();
		this.getEnterpriseSize();
		this.getCreditRating();
		this.getEntLevel();
	},
	methods: {
		async getEntType()
		{
			var res = await this.$API.invite.inviteDic.getInviteDicByCode.get({code:'entType'});
			if (res.code == 200) {
				this.filterData[0].options=this.filterData[0].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async getEnterpriseSize()
		{
			var res = await this.$API.invite.inviteDic.getInviteDicByCode.get({code:'enterpriseSize'});
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async getCreditRating()
		{
			var res = await this.$API.invite.inviteDic.getInviteDicByCode.get({code:'creditRating'});
			if (res.code == 200) {
				this.filterData[2].options=this.filterData[2].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async getEntLevel()
		{
			var res = await this.$API.invite.inviteDic.getInviteDicByCode.get({code:'entLevel'});
			if (res.code == 200) {
				this.filterData[3].options=this.filterData[3].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//添加
		createEnt() {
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
				this.$refs.detailsDialog.open("setting").setData(row)
			})
		},
		//删除
		async table_del(row) {
			var res = await this.$API.invite.inviteEnt.deleteInviteEnt.post({entId: row.entId});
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
				var entIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					entIdArr.push(this.selection[i].entId);
				}
				const loading = this.$loading();
				var res = await this.$API.invite.inviteEnt.deleteInviteEntByIds.post({ids: entIdArr});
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
		filterChange(data){
			this.search.entType = data.entType;
			this.search.enterpriseSize = data.enterpriseSize;
			this.search.creditRating = data.creditRating;
			this.search.entLevel = data.entLevel;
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
