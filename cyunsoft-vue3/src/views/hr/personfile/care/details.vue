<template>
	<el-drawer title="人员关怀记录详情" v-model="visible" :size="800" destroy-on-close @closed="$emit('closed')">
		<el-container v-loading="loading">
			<el-main>
				<el-form>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="排序号" prop="sortNo">{{form.sortNo}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="关怀人员" prop="userId">{{form.userName}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="关怀主题" prop="subject">{{form.subject}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="关怀类型" prop="careType">{{form.careTypeName}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="关怀时间" prop="careTime">{{form.careTime}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="关怀经费" prop="careFunds">{{form.careFunds}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-form-item label="参与人" prop="joinUser">{{form.joinUser}}
					</el-form-item>
					<el-form-item label="关怀效果" prop="careResult">{{form.careResult}}
					</el-form-item>
					<el-form-item label="关怀备注">{{form.remark}}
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
				subject: '',
				userName: '',
				careTime:'',
				careTypeName:'',
				careFunds: '',
				joinUser: '',
				careResult: "",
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
			this.form.subject = data.subject
			this.form.careTime = data.careTime
			this.form.careTypeName = data.careTypeName
			this.form.applyTime = data.applyTime
			this.form.careFunds = data.careFunds
			this.form.joinUser = data.joinUser
			this.form.careResult = data.careResult
			this.form.attachId = data.attachId
			this.form.remark = data.remark
		},
	}
}
</script>

<style>
</style>
