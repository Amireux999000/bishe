<template>
	<el-drawer title="KPI考核计划详情" v-model="visible" :size="800" destroy-on-close @closed="$emit('closed')">
		<el-container v-loading="loading">
			<el-main>
				<el-form>
					<el-form-item label="考核计划标题" prop="title">{{form.title}}
					</el-form-item>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="排序号" prop="sortNo">{{form.sortNo}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="考核规则" prop="kpiRule">{{form.kpiRuleTypeName}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="考核时间段(开始)" prop="beginTime">{{form.beginTime}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="考核时间段(结束)" prop="endTime">{{form.endTime}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="考核指标集" prop="itemId">{{form.itemTitle}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-form-item label="考核计划备注">{{form.remark}}
					</el-form-item>
					<el-form-item label="相关附件" v-if="form.attachId!=''">
						<attach-menu :attachIds="form.attachId" :roleFlag="3" :preview="true"></attach-menu>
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
import AttachMenu from '@/views/module/attachMenu'
export default {
	emits: ['success', 'closed'],
	components: {
		AttachMenu,
	},
	data() {
		return {
			loading: false,
			form: {
				planId: '',
				sortNo:0,
				title: '',
				kpiRuleTypeName: '',
				beginTime: '',
				endTime:'',
				itemTitle:'',
				attachId: '',
				remark: ''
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
			this.form.planId = data.planId
			this.form.sortNo = data.sortNo
			this.form.title = data.title
			this.form.attachId = data.attachId
			this.form.kpiRuleTypeName = data.kpiRuleTypeName
			this.form.beginTime = data.beginTime
			this.form.endTime = data.endTime
			this.form.itemTitle = data.itemTitle
			this.form.remark = data.remark
		},
		async getMyHrKpiPlanById(data)
		{
			let res = await this.$API.hr.hrKpiPlan.getMyHrKpiPlanById.get({planId:data});
			{
				if(res.code==200)
				{
					this.form.planId = res.data.planId
					this.form.sortNo = res.data.sortNo
					this.form.title = res.data.title
					this.form.attachId = res.data.attachId
					this.form.kpiRuleTypeName = res.data.kpiRuleTypeName
					this.form.beginTime = res.data.beginTime
					this.form.endTime = res.data.endTime
					this.form.itemTitle = res.data.itemTitle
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
