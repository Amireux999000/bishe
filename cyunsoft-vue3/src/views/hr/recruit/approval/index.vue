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
					<el-input v-model="search.keyword" placeholder="标题" clearable></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="recordId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="计划标题" prop="planTitle" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="标题" prop="title" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="需求部门" prop="deptName" width="150"></el-table-column>
				<el-table-column label="所需人数" prop="userCount" width="100">
					<template #default="scope">
						{{scope.row.userCount}}/人
					</template>
				</el-table-column>
				<el-table-column label="审批状态" prop="status" width="100">
					<template #default="scope">
						<el-tag type="success" size="small" v-if="scope.row.status==='1'">通过</el-tag>
						<el-tag type="danger" size="small" v-else-if="scope.row.status==2">未通过</el-tag>
						<el-tag type="info" size="small" v-else>审批中</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="要求到岗日期" prop="lastTime" width="100"></el-table-column>
				<el-table-column label="工种" prop="workJobName" width="150"></el-table-column>
				<el-table-column label="招聘类型" prop="occupationName" width="150"></el-table-column>
				<el-table-column label="创建时间" prop="createTime" width="150"></el-table-column>
				<el-table-column label="备注说明" prop="remark" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="100">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							<el-button text type="primary" size="small" @click="doApproval(scope.row, scope.$index)" v-if="scope.row.status=='0'">审批</el-button>
						</el-button-group>
					</template>
				</el-table-column>
			</scTable>
		</el-main>
	</el-container>
	<recordDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></recordDetails>
</template>

<script>
import recordDetails from '@/views/hr/recruit/requirements/details'
import scSelectFilter from '@/components/scSelectFilter'
export default {
	name: 'Hr Recruit Approval Manage',
	components: {
		scSelectFilter,
		recordDetails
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
					title: "学历类型",
					key: "education",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "招聘类型",
					key: "occupation",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "审批状态",
					key: "status",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					},
						{
							label: "审批中",
							value: "0"
						},
						{
							label: "通过",
							value: "1"
						},
						{
							label: "未通过",
							value: "1"
						}
					]
				}
			],

			apiObj: this.$API.hr.hrRecruitNeeds.getApprovedHrRecruitNeedsList,
			search: {
				date:'',
				education:'',
				occupation:'',
				status:'',
				keyword:'',
			}
		}
	},
	mounted() {
		this.getSysDicByCode();
	},
	methods: {
		async getSysDicByCode()
		{
			var res = await this.$API.hr.hrDic.getHrDicByCode.get({code:'education'});
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
			res = await this.$API.hr.hrDic.getHrDicByCode.get({code:'occupation'});
			if (res.code == 200) {
				this.filterData[2].options=this.filterData[2].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.education = data.education;
			this.search.occupation = data.occupation;
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
		},
		//编辑
		doApproval(row,index)
		{
			this.$confirm('请您审批是否通过?', '提示', {
				distinguishCancelAndClose:true,
				confirmButtonText: '通过',
				cancelButtonText: '不通过',
				type: 'warning'
			}).then(async () => {
				var res = await this.$API.hr.hrRecruitNeeds.updateHrRecruitNeeds.post({recordId: row.recordId, status: "1"});
				if (res.code == 200) {
					this.$refs.table.refresh()
					this.$message.success(res.message)
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
			}).catch(async (action) => {
				if(action === 'cancel')
				{
					var res = await this.$API.hr.hrRecruitNeeds.updateHrRecruitNeeds.post({recordId: row.recordId, status: "2"});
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
