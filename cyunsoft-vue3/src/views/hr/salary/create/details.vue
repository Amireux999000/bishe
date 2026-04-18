<template>
	<el-drawer title="人员薪资记录详情" v-model="visible" :size="800" destroy-on-close @closed="$emit('closed')">
		<el-container v-loading="loading">
			<el-main>
				<el-form>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="排序号" prop="sortNo">{{form.sortNo}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="人员姓名" prop="userId">{{form.userName}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="薪资年度" prop="year">{{form.year}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="薪资月份" prop="month">{{form.month}}月
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="岗位工资" prop="postSalary">{{form.postSalary}}
								/元
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="薪级工资" prop="levelSalary">{{form.levelSalary}}
								/元
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="粮油补贴" prop="foodSalary">{{form.foodSalary}}
								/元
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="特殊岗位津贴" prop="otherPassSalary">{{form.postSalaryOther}}
								/元
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="交通补贴" prop="transportSalary">{{form.transportSalary}}
								/元
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="岗位津贴" prop="postAllowance">{{form.postAllowance}}
								/元
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="应发合计" prop="sumAmount">{{form.sumAmount}}
								/元
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="退休金" prop="pensoin">{{form.pensoin}}
								/元
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="失业保险" prop="unemployment">{{form.unemployment}}
								/元
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="医保" prop="medical">{{form.medical}}
								/元
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="公积金" prop="accumulationFund">{{form.accumulationFund}}
								/元
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="个人所得税" prop="tax">{{form.tax}}
								/元
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="其它费用" prop="costOther">{{form.costOther}}
								/元
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="实扣费用" prop="realCost">{{form.realCost}}
								/元
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="实发工资" prop="realSalary">{{form.realSalary}}
								/元
							</el-form-item>
						</el-col>
					</el-row>
					<el-form-item label="薪资备注">{{form.remark}}
					</el-form-item>
				</el-form>
				<el-footer style="text-align: center;">
					<el-button @click="visible=false">关闭</el-button>
				</el-footer>
			</el-main>
		</el-container>
	</el-drawer>
</template>

<script>
export default {
	emits: ['success', 'closed'],
	components: {
	},
	data() {
		return {
			loading: false,
			form: {
				recordId: "",
				sortNo: 0,
				userName: "",
				year: "",
				month: "",
				postSalary: 0,
				levelSalary: 0,
				foodSalary: 0,
				otherPassSalary: 0,
				transportSalary: 0,
				postAllowance: 0,
				sumAmount: 0,
				pensoin: 0,
				unemployment: 0,
				medical: 0,
				accumulationFund: 0,
				tax: 0,
				costOther: 0,
				realCost: 0,
				realSalary: 0,
				msgType: "",
				remark:""
			},
			visible: false,
			isSaveing: false,
		}
	},
	mounted() {

	},
	methods: {
		//显示
		open(model){
			this.model=model;
			this.visible = true;
			return this;
		},
		//表单注入数据
		setData(data){
			this.form.recordId = data.recordId
			this.form.sortNo = data.sortNo
			this.form.userName = data.userName
			this.form.year = data.year
			this.form.month = data.month
			this.form.postSalary = data.postSalary
			this.form.levelSalary = data.levelSalary
			this.form.foodSalary = data.foodSalary
			this.form.postSalaryOther = data.postSalaryOther
			this.form.transportSalary = data.transportSalary
			this.form.postAllowance = data.postAllowance
			this.form.sumAmount = data.sumAmount
			this.form.pensoin = data.pensoin
			this.form.unemployment = data.unemployment
			this.form.medical = data.medical
			this.form.accumulationFund = data.accumulationFund
			this.form.tax = data.tax
			this.form.costOther = data.costOther
			this.form.realCost = data.realCost
			this.form.realSalary = data.realSalary
			this.form.msgType = data.msgType
			this.form.remark = data.remark
		},
		async getHrSalaryRecordById(data)
		{
			let res = await this.$API.hr.hrSalary.getHrSalaryRecordById.get({recordId:data});
			{
				if(res.code==200)
				{
					this.form.recordId = res.data.recordId
					this.form.sortNo = res.data.sortNo
					this.form.userName = res.data.userName
					this.form.year = res.data.year
					this.form.month = res.data.month
					this.form.postSalary = res.data.postSalary
					this.form.levelSalary = res.data.levelSalary
					this.form.foodSalary = res.data.foodSalary
					this.form.postSalaryOther = res.data.postSalaryOther
					this.form.transportSalary = res.data.transportSalary
					this.form.postAllowance = res.data.postAllowance
					this.form.sumAmount = res.data.sumAmount
					this.form.pensoin = res.data.pensoin
					this.form.unemployment = res.data.unemployment
					this.form.medical = res.data.medical
					this.form.accumulationFund = res.data.accumulationFund
					this.form.tax = res.data.tax
					this.form.costOther = res.data.costOther
					this.form.realCost = res.data.realCost
					this.form.realSalary = res.data.realSalary
					this.form.msgType = res.data.msgType
					this.form.remark = res.data.remark
				}else
				{
					this.$alert(res.message, "提示", {type: 'error'})
				}
			}
		}
	}
}
</script>

<style>
</style>
