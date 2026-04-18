<template>
	<el-drawer title="项目详情" v-model="visible" :size="800" destroy-on-close @closed="$emit('closed')">
		<el-container v-loading="loading">
			<el-main>
				<el-form>
					<el-form-item label="项目名称" prop="title">{{form.title}}
					</el-form-item>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="项目级别" prop="proLevel">{{form.proLevelName}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="项目编号" prop="proCode">{{form.proCode}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="项目类型" prop="proSort">{{form.sortName}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="项目审批人" prop="approvalUser">{{form.approvalUserName}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="开始时间" prop="beginTime">{{form.beginTime}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="结束时间" prop="endTime">{{form.endTime}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="项目经理" prop="manager">{{form.managerUserName}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="项目预算" prop="budget">{{form.budget}}/元
							</el-form-item>
						</el-col>
					</el-row>
					<el-form-item label="项目备注">{{form.remark}}
					</el-form-item>
					<el-form-item label="相关附件" v-if="form.attachId!=''">
						<attach-menu :attachIds="form.attachId" :roleFlag="form.attachRole" :preview="true" ></attach-menu>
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
		AttachMenu
	},
	data() {
		return {
			loading: false,
			form: {
				proId:'',
				title: '',
				proLevelName: '',
				proCode: '',
				sortName:'',
				approvalUserName:'',
				beginTime:'',
				endTime:'',
				managerUserName: '',
				budget: 0,
				taskUsers: '',
				joinDept:'',
				remark:'',
				attachId:''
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
			this.form.proId = data.proId
			this.form.title = data.title
			this.form.proLevelName = data.proLevelName
			this.form.proCode = data.proCode
			this.form.sortName = data.sortName
			this.form.approvalUserName = data.approvalUserName
			this.form.beginTime = data.beginTime
			this.form.endTime = data.endTime
			this.form.managerUserName = data.managerUserName
			this.form.budget = data.budget
			this.form.taskUsers = data.taskUsers
			this.form.joinDept = data.joinDept
			this.form.remark = data.remark
			this.form.attachId = data.attachId
		},
	}
}
</script>

<style>
</style>
