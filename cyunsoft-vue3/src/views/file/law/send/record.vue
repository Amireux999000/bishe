<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" :disabled="mode=='show'" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="制度标题" prop="title">
				<el-input v-model="form.title" placeholder="制度标题" clearable maxlength="80"></el-input>
			</el-form-item>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="排序号" prop="sortNo">
						<el-input-number v-model="form.sortNo" placeholder="排序号" clearable></el-input-number>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="版本号" prop="version">
						<el-input v-model="form.version" placeholder="版本号" clearable maxlength="80"></el-input>
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item label="制度摘要">
				<sc-editor v-model="form.content" placeholder="请输入" :templates="templates" :height="200" clearable style="width: 100%;"></sc-editor>
			</el-form-item>
			<el-form-item label="相关附件" prop="attachId">
				<sc-upload-file :apiObj="apiObj" v-model="fileList" :data="{module:'law'}" :limit="1" :showFileList="false" @success="addNewFile"
								tip="只能上传单个文件不要超过10M,请上传Word格式文件"  accept="application/msword,application/vnd.openxmlformats-officedocument.wordprocessingml.document">
					<el-button type="primary" icon="el-icon-upload">上传附件</el-button>
				</sc-upload-file>
				<attach-menu v-model:attachIds="form.attachId" :roleFlag="4" :preview="true"></attach-menu>
			</el-form-item>
		</el-form>
		<template #footer>
			<el-button @click="visible=false">取 消</el-button>
			<el-button v-if="mode!='show'" type="primary" :loading="isSaveing" @click="submit()">保 存</el-button>
		</template>
	</el-dialog>

</template>
<script>
import {defineAsyncComponent} from "vue";
import msgBoxCheckBox from "@/views/module/msgBoxCheckBox";
import selectUserDialog from "@/views/module/selectUserDialog";
import AttachMenu from '@/views/module/attachMenu'
const scEditor = defineAsyncComponent(() => import('@/components/scEditor'));
export default {
	emits: ['success', 'closed'],
	components: {
		msgBoxCheckBox,
		scEditor,
		selectUserDialog,
		AttachMenu
	},
	data() {
		return {
			visible: false,
			isSaveing: false,
			mode: "add",
			titleMap: {
				add: '创建制度文档',
				edit: '编辑制度文档',
				show: '查看'
			},
			fileList: [],
			apiObj: this.$API.file.attach.uploadFile,
			templates: [],
			form: {
				recordId: '',
				title: '',
				sortId:'',
				sortNo: 0,
				version: '',
				status:'0',
				content: '',
				attachId: '',
			},
			rules: {
				title: [
					{required: true, message: '制度标题不能为空', trigger: 'blur'}
				],
				version: [
					{required: true, message: '版本号不能为空', trigger: 'blur'}
				]
			}
		}
	},
	mounted() {
	},
	methods: {
		//显示
		open(mode = 'add') {
			this.mode = mode;
			this.visible = true;
			return this
		},
		submit() {
			this.$refs.dialogForm.validate(async (valid) => {
				if (valid) {
					this.isSaveing = true;
					var res;
					if (this.mode == "add") {
						res = await this.$API.file.fileLaw.insertFileLawRecord.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.file.fileLaw.updateFileLawRecord.post(this.form);
					}
					this.isSaveing = false;
					if (res.code == 200) {
						this.$emit('success')
						this.visible = false;
						this.$message.success("操作成功")
					} else {
						this.$alert(res.message, "提示", {type: 'error'})
					}
				}
			})
		},
		setData(data) {
			if(this.mode=="add")
			{
				this.form.sortId = data.sortId
			}else
			{
				this.form.recordId = data.recordId
				this.form.title = data.title
				this.form.sortId = data.sortId
				this.form.sortNo = data.sortNo
				this.form.version = data.version
				this.form.content = data.content
				this.form.attachId = data.attachId
			}
		},
		addNewFile(res, file)
		{
			this.form.attachId = res.data.attachId;
		}
	}
}
</script>

<style>
.customWidth {
	width: 60%;
}
</style>
