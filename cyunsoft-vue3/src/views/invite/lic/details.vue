<template>
	<el-drawer title="证照详情" v-model="visible" :size="800" destroy-on-close @closed="$emit('closed')">
		<el-container v-loading="loading">
			<el-main>
				<el-form>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="证照名称" prop="title">{{form.title}}</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="证照编号" prop="codeNo">{{form.codeNo}}</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="关联企业" prop="name">{{form.name}}</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="证照类型" prop="licTypeName">{{form.licTypeName}}</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="生效日期" prop="beginTime">{{form.beginTime}}</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="截止日期" prop="endTime">{{form.endTime}}</el-form-item>
						</el-col>
					</el-row>
					<el-form-item label="证照备注">{{form.remark}}</el-form-item>
					<el-form-item label="证照附件" v-if="form.attachId!=''">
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
				licId: '',
				sortNo: '',
				name: '',
				title: '',
				codeNo: '',
				licTypeName:'',
				beginTime: '',
				endTime: '',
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
			this.form.licId = data.licId
			this.form.sortNo = data.sortNo
			this.form.name = data.name
			this.form.title = data.title
			this.form.codeNo = data.codeNo
			this.form.licTypeName = data.licTypeName
			this.form.beginTime = data.beginTime
			this.form.endTime = data.endTime
			this.form.attachId = data.attachId
			this.form.remark = data.remark
		},
	}
}
</script>

<style>
</style>
