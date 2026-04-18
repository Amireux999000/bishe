<template>
	<el-dialog :title="titleMap[mode]" v-model="visible"  customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" :disabled="mode=='show'" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="预算标题" prop="title">
				<el-input v-model="form.title" placeholder="预算标题" maxlength="80" clearable></el-input>
			</el-form-item>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="排序号" prop="sortNo">
						<el-input-number v-model="form.sortNo" placeholder="排序号" clearable></el-input-number>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="关联项目" prop="proId">
						<sc-select v-model="form.proId" :apiObj="$API.project.proRecord.getProRecordListForSelect" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="费用类型" prop="costId">
						<sc-select v-model="form.costId" :params="{code:'costType'}" :apiObj="$API.project.proDic.getProDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="预算金额" prop="funds">
						<el-input-number v-model="form.funds" placeholder="预算金额" maxlength="80" clearable></el-input-number>/元
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item label="预算说明" prop="remark">
				<el-input v-model="form.remark" placeholder="预算说明" clearable type="textarea" maxlength="380"></el-input>
			</el-form-item>
			<el-form-item label="相关附件">
				<sc-upload-file :apiObj="apiObj" v-model="fileList" :data="{module:'project'}" :showFileList="false" @success="addNewFile">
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
import AttachMenu from '@/views/module/attachMenu'
export default {
	emits: ['success', 'closed'],
	components: {AttachMenu},
	data() {
		return {
			visible: false,
			isSaveing: false,
			mode: "add",
			titleMap: {
				add: '添加项目预算记录',
				edit: '编辑项目预算记录',
				show: '查看'
			},
			fileList: [],
			apiObj: this.$API.file.attach.uploadFile,
			form: {
				recordId: '',
				proId:"",
				sortNo:0,
				title: "",
				costId: '',
				funds: 0,
				remark: '',
				attachId: '',
			},
			rules: {
				title: [
					{required: true, message: '预算标题不能为空', trigger: 'blur'}
				],
				costType: [
					{required: true, message: '费用类型不能为空', trigger: 'blur'}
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
						res = await this.$API.project.proBudget.insertProBudget.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.project.proBudget.updateProBudget.post(this.form);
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
			this.form.proId = data.proId
			this.form.sortNo = data.sortNo
			this.form.title = data.title
			this.form.costId = data.costId
			this.form.funds = data.funds
			this.form.attachId = data.attachId
			this.form.remark = data.remark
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
