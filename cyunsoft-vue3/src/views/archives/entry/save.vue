<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="档案标题" prop="title">
				<el-input v-model="form.title" placeholder="档案标题" maxlength="80" clearable></el-input>
			</el-form-item>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="采集类型" prop="archivesEnterType">
						<sc-select v-model="form.archivesEnterType" :params="{code:'archivesEnterType'}" :apiObj="$API.archives.archivesDic.getArchivesDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="档案来源" prop="archivesSource">
						<sc-select v-model="form.archivesSource" :params="{code:'archivesSource'}" :apiObj="$API.archives.archivesDic.getArchivesDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="文件数量" prop="fileQuantity">
						<el-input-number v-model="form.fileQuantity" clearable min="0"></el-input-number>/份
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="文件数量" prop="pages">
						<el-input-number v-model="form.pages" clearable min="0"></el-input-number>/页
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item label="档案摘要" prop="subject">
				<el-input type="textarea" v-model="form.subject" placeholder="档案摘要" maxlength="380" clearable></el-input>
			</el-form-item>
			<el-form-item label="备注说明" prop="remark">
				<el-input type="textarea" v-model="form.remark" placeholder="备注说明" maxlength="380" clearable></el-input>
			</el-form-item>
			<el-form-item label="档案文件" prop="attachId">
				<sc-upload-file :apiObj="apiObj"  v-model="fileList" :data="{module:'archives'}" :showFileList="false" @success="addNewFile">
					<el-button type="primary" icon="el-icon-upload">上传附件</el-button>
				</sc-upload-file>
				<attach-menu v-model:attachIds="form.attachId" :roleFlag="4" :preview="true"></attach-menu>
			</el-form-item>
		</el-form>
		<template #footer>
			<el-button @click="visible=false">取 消</el-button>
			<el-button v-if="mode!='show'" type="primary" :loading="isSaveing" @click="submit()">确 认</el-button>
		</template>
	</el-dialog>

</template>
<script>
import AttachMenu from "@/views/module/attachMenu.vue";
export default {
	emits: ['success', 'closed'],
	components: {
		AttachMenu,
	},
	data() {
		return {
			visible: false,
			isSaveing: false,
			mode: "add",
			titleMap: {
				add: '档案登记',
				edit: '档案登记',
			},
			fileList:[],
			apiObj:this.$API.file.attach.uploadFile,
			form: {
				recordId:'',
				title: '',
				archivesEnterType: '',
				archivesSource: '',
				fileQuantity: 0,
				pages: 0,
				subject:'',
				remark: '',
				attachId:'',
			},
			rules: {
				title: [
					{required: true, message: '档案标题不能为空', trigger: 'blur'}
				],
				archivesEnterType:[
					{required: true, message: '档案类型不能为空', trigger: 'blur'}
				],
				archivesSource:[
					{required: true, message: '档案来源不能为空', trigger: 'blur'}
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
						res = await this.$API.archives.archivesEnter.insertArchivesEnter.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.archives.archivesEnter.updateArchivesEnter.post(this.form);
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
			this.form.recordId = data.recordId
			this.form.title = data.title
			this.form.archivesEnterType = data.archivesEnterType
			this.form.archivesSource = data.archivesSource
			this.form.fileQuantity = data.fileQuantity
			this.form.pages = data.pages
			this.form.subject = data.subject
			this.form.remark = data.remark
			this.form.attachId = data.attachId
		},
		addNewFile(res, file)
		{
			let tArr =[];
			if(this.form.attachId!=undefined&&this.form.attachId!=null&&this.form.attachId!=''){
				tArr = this.form.attachId.split(",");
			}
			tArr.push(res.data.attachId);
			this.form.attachId = tArr.join(",");
		}
	}
}
</script>

<style>
.customWidth {
	width: 60%;
}
</style>
