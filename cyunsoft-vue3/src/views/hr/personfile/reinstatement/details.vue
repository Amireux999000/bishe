<template>
	<el-drawer title="人员复职详情" v-model="visible" :size="800" destroy-on-close @closed="$emit('closed')">
		<el-container v-loading="loading">
			<el-main>
				<el-form>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="排序号" prop="sortNo">{{form.sortNo}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="复职类型" prop="reinstatementType">{{form.reinstatementTypeName}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="复职人员" prop="userId">{{form.userName}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="复薪日期" prop="salaryTime">{{form.salaryTime}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="申请日期" prop="applyTime">{{form.applyTime}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="计划复职日期" prop="planTime">{{form.planTime}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-form-item label="复职手续">{{form.reinstatementCondition}}
					</el-form-item>
					<el-form-item label="备注说明">{{form.remark}}
					</el-form-item>
					<el-form-item label="相关附件" v-if="form.attachId!=''">
						<attach-menu :attachIds="form.attachId" :roleFlag="3" :preview="true" ></attach-menu>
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
				recordId: '',
				sortNo: '',
				reinstatementTypeName: '',
				userName: '',
				applyTime: '',
				salaryTime: '',
				planTime: "",
				reinstatementCondition:'',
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
			this.form.recordId = data.recordId
			this.form.sortNo = data.sortNo
			this.form.userName = data.userName
			this.form.reinstatementTypeName = data.reinstatementTypeName
			this.form.applyTime = data.applyTime
			this.form.salaryTime = data.salaryTime
			this.form.planTime = data.planTime
			this.form.reinstatementCondition = data.reinstatementCondition
			this.form.attachId = data.attachId
			this.form.remark = data.remark
		},
	}
}
</script>

<style>
</style>
