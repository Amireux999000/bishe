<template>
	<el-drawer title="客户信息详情" v-model="visible" :size="800" destroy-on-close @closed="$emit('closed')">
		<el-container v-loading="loading">
			<el-main>
				<el-form>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="排序号" prop="sortNo">{{form.sortNo}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="客户编号" prop="customerCode">{{form.customerCode}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="客户名称(Cn)" prop="cnName">{{form.cnName}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="客户名称(En)" prop="enName">{{form.enName}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="客户等级" prop="level">{{form.levelName}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="客户来源" prop="source">{{form.sourceName}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="企业类型" prop="customerType">{{form.customerTypeName}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="企业性质" prop="nature">{{form.natureName}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="所属行业" prop="industry">{{form.industryName}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="当前阶段" prop="selStage">{{form.selStageName}}
							</el-form-item>
						</el-col>
					</el-row>

					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="客户画像" prop="userPortrait">{{form.userPortraitName}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="需求产品" prop="focusProduct">{{form.focusProductName}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="合作意向" prop="intention">
								<el-tag type="success" v-if="form.intention=='1'">强烈</el-tag>
								<el-tag type="warning" v-else-if="form.intention=='2'">一般</el-tag>
								<el-tag type="info" v-else>暂无可能</el-tag>
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="竞争对手" prop="opponent">{{form.opponent}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="统一信用代码" prop="creditCode">{{form.creditCode}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="注册资本" prop="registerCapital">{{form.registerCapital}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="注册日期" prop="registerDate">{{form.registerDate}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="营业期限" prop="timeOfVaildity">{{form.timeOfVaildity}}
							</el-form-item>
						</el-col>
					</el-row>

					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="企业法人" prop="legalPerson">{{form.legalPerson}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="经营状态" prop="businessStatus">{{form.businessStatusName}}
							</el-form-item>
						</el-col>
					</el-row>

					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="企业电话" prop="tel">{{form.tel}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="企业传真" prop="fax">{{form.fax}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="企业邮件" prop="eMail">{{form.eMail}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="企业网站" prop="webSite">{{form.webSite}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-form-item label="客户简介" prop="remark">{{form.remark}}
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
				customerId:'',
				sortNo:0,
				customerCode:"",
				cnName: '',
				enName: '',
				levelName: '',
				source:'',
				customerTypeName:'',
				natureName:'',
				industryName:'',
				selStageName: '',
				userPortraitName: '',
				focusProductName:"",
				intention:"2",
				opponent:"",
				creditCode:"",
				registerCapital:"",
				registerDate:"",
				timeOfVaildity:"",
				legalPerson:"",
				businessStatusName:"",
				tel:"",
				fax:"",
				eMail:"",
				webSite:"",
				remark:'',
			},
			visible: false,
			isSaveing: false,
		}
	},
	mounted() {

	},
	methods: {
		//显示
		open(){
			this.visible = true;
			return this;
		},
		//表单注入数据
		async getCrmCustomerById(data){
			let res = await this.$API.crm.crmCustomer.getCrmCustomerById.get({customerId:data});
			{
				if(res.code==200)
				{
					this.form.customerId = res.data.customerId
					this.form.sortNo = res.data.sortNo
					this.form.customerCode = res.data.customerCode
					this.form.cnName = res.data.cnName
					this.form.enName = res.data.enName
					this.form.levelName = res.data.levelName
					this.form.sourceName = res.data.sourceName
					this.form.customerTypeName = res.data.customerTypeName
					this.form.natureName = res.data.natureName
					this.form.industryName = res.data.industryName
					this.form.selStageName = res.data.selStageName
					this.form.userPortraitName = res.data.userPortraitName
					this.form.focusProductName = res.data.focusProductName
					this.form.intention = res.data.intention
					this.form.opponent = res.data.opponent
					this.form.creditCode = res.data.creditCode
					this.form.registerCapital = res.data.registerCapital
					this.form.registerDate = res.data.registerDate
					this.form.timeOfVaildity = res.data.timeOfVaildity
					this.form.legalPerson = res.data.legalPerson
					this.form.businessStatusName = res.data.businessStatusName
					this.form.tel = res.data.tel
					this.form.fax = res.data.fax
					this.form.eMail = res.data.eMail
					this.form.webSite = res.data.webSite
					this.form.remark = res.data.remark
				}else
				{
					this.$alert(res.message, "提示", {type: 'error'})
				}
			}
		},
	}
}
</script>

<style>
</style>
