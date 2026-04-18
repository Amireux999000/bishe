<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="投标企业" prop="entId">
						<el-select v-model="form.entId" clearable filterable remote :remote-method="remoteMethod" style="width: 100%" placeholder="输入公司名称、或统一信用代码、公司编号进行查询选择">
							<el-option v-for="item in options" :key="item.value" :label="item.label" :value="item.value"></el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="招标项目" prop="inviteId">
						<el-select v-model="form.inviteId" clearable filterable remote :remote-method="remoteMethod1" style="width: 100%" placeholder="项目名称、编号">
							<el-option v-for="item in options1" :key="item.value" :label="item.label" :value="item.value"></el-option>
						</el-select>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="投标日期" prop="revTime">
						<el-date-picker v-model="form.revTime" placeholder="投标日期" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="联系人" prop="linkMan">
						<el-input v-model="form.linkMan" placeholder="联系人" clearable maxlength="40"></el-input>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="联系电话" prop="tel">
						<el-input v-model="form.tel" placeholder="联系电话" clearable maxlength="40"></el-input>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="电子邮件" prop="email">
						<el-input v-model="form.email" placeholder="电子邮件" clearable maxlength="40"></el-input>
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item label="备注说明" prop="remark">
				<el-input v-model="form.remark" placeholder="备注说明" clearable maxlength="380" type="textarea"></el-input>
			</el-form-item>
			<el-form-item label="招标文件" prop="attachId">
				<sc-upload-file :apiObj="apiObj"  v-model="fileList" :data="{module:'invite'}" :showFileList="false" @success="addNewFile">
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
import selectDeptDialog from "@/views/module/selectDeptDialog.vue";
import AttachMenu from "@/views/module/attachMenu.vue";

export default {
	emits: ['success', 'closed'],
	components: {
		AttachMenu,
		selectDeptDialog
	},
	data() {
		return {
			visible: false,
			isSaveing: false,
			mode: "add",
			titleMap: {
				add: '创建投标记录',
				edit: '编辑投标记录',
			},
			fileList:[],
			options: [],
			options1:[],
			apiObj:this.$API.file.attach.uploadFile,
			form: {
				recordId:'',
				entId: '',
				inviteId: "",
				revTime: '',
				attachId: '',
				linkMan:'',
				tel:'',
				email:'',
				remark: '',
				status:'0'
			},
			rules: {
				entId: [
					{required: true, message: '投标企业不能为空', trigger: 'blur'}
				],
				inviteId: [
					{required: true, message: '招标项目不能为空', trigger: 'blur'}
				],
				revTime: [
					{required: true, message: '投标日期不能为空', trigger: 'blur'}
				],
				linkMan:[
					{required: true, message: '联系人不能为空', trigger: 'blur'}
				],
				tel: [
					{required: true, message: '联系电话不能为空', trigger: 'blur'}
				],
				email: [
					{required: true, message: '电子邮件不能为空', trigger: 'blur'}
				]
			}
		}
	},
	mounted() {
		this.remoteMethod1("");
		this.remoteMethod("");
	},
	methods: {
		async remoteMethod1(query){
			let res = await this.$API.invite.inviteRecord.getInviteRecordListForSelect.get({keyword:query});
			if (res.code == 200) {
				this.options1 = res.data
			}
		},
		async remoteMethod(query){
			let res = await this.$API.invite.inviteEnt.getInviteEntListForSelect.get({keyword:query});
			if (res.code == 200) {
				this.options = res.data
			}
		},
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
						res = await this.$API.invite.inviteBidding.insertInviteBidding.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.invite.inviteBidding.updateInviteBidding.post(this.form);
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
		addNewFile(res, file)
		{
			let tArr =[];
			if(this.form.attachId!=undefined&&this.form.attachId!=null&&this.form.attachId!=''){
				tArr = this.form.attachId.split(",");
			}
			tArr.push(res.data.attachId);
			this.form.attachId = tArr.join(",");
		},
		setData(data) {
			this.form.recordId = data.recordId
			this.form.entId = data.entId
			this.form.inviteId = data.inviteId
			this.form.revTime = data.revTime
			this.form.attachId = data.attachId
			this.form.linkMan = data.linkMan
			this.form.tel = data.tel
			this.form.email = data.email
			this.form.remark = data.remark
		},
	}
}
</script>

<style>
.customWidth {
	width: 60%;
}
</style>
