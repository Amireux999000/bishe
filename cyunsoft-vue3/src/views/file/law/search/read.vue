<template>
	<el-drawer title="制度详情" v-model="visible" :size="800" destroy-on-close @closed="$emit('closed')">
		<el-container v-loading="loading">
			<el-main>
				<el-form>
					<el-form-item label="制度标题" prop="title">
						{{form.title}}
					</el-form-item>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="所属分类" prop="sortName">
								{{form.sortName}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="版本号" prop="version">
								{{form.version}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-form-item label="制度摘要">
						<div v-html="form.content"></div>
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
				recordId: '',
				title: '',
				sortName:'',
				sortNo: 0,
				version: '',
				status:'0',
				content: '',
				attachId: '',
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
			this.form.title = data.title
			this.form.sortName = data.sortName
			this.form.sortNo = data.sortNo
			this.form.version = data.version
			this.form.content = data.content
			this.form.attachId = data.attachId
			this.setFileLawRecordReader(this.form.recordId);
		},
		async setFileLawRecordReader(recordId){
			await this.$API.file.fileLaw.setFileLawRecordReader.post({recordId:recordId});
		}

	}
}
</script>

<style>
</style>
