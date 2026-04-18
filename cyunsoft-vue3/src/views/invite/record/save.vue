<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="招标标题" prop="title">
						<el-input v-model="form.title" clearable maxlength="50" placeholder="招标标题" ></el-input>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="项目编号" prop="codeNo">
						<el-input v-model="form.codeNo" clearable maxlength="50" placeholder="项目编号" ></el-input>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="招标年度" prop="year">
						<el-date-picker v-model="form.year" placeholder="招标年度" type="year" value-format="YYYY" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="招标部门" prop="deptId">
						<select-dept-dialog v-model:deptId="form.deptId" :mode="false"/>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="招标类型" prop="inviteType">
						<sc-select v-model="form.inviteType" :params="{code:'inviteType'}" :apiObj="$API.invite.inviteDic.getInviteDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="是否分包" prop="packageType">
						<el-radio-group v-model="form.packageType">
							<el-radio-button label="0">整包</el-radio-button>
							<el-radio-button label="1">分包</el-radio-button>
						</el-radio-group>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="开始时间" prop="beginTime">
						<el-date-picker v-model="form.beginTime" placeholder="开始时间" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="结束时间" prop="endTime">
						<el-date-picker v-model="form.endTime" placeholder="结束时间" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="评标小组" prop="teamId">
						<sc-select v-model="form.teamId" :apiObj="$API.invite.inviteTeam.getInviteTeamListForSelect" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="投标企业" prop="joinEnt">
						<el-select v-model="form.joinEnt" clearable filterable multiple remote :remote-method="remoteMethod" style="width: 100%" placeholder="输入公司名称、或统一信用代码、公司编号进行查询选择">
							<el-option v-for="item in options" :key="item.value" :label="item.label" :value="item.value"></el-option>
						</el-select>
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
				add: '发布招标信息',
				edit: '编辑招标信息',
			},
			fileList:[],
			options: [],
			apiObj:this.$API.file.attach.uploadFile,
			form: {
				recordId:'',
				title: '',
				codeNo: "",
				inviteType: '',
				packageType: '0',
				year: '',
				joinEnt: '',
				attachId:'',
				deptId:'',
				teamId:'',
				beginTime:'',
				endTime:'',
				remark:'',
			},
			rules: {
				title: [
					{required: true, message: '招标标题不能为空', trigger: 'blur'}
				],
				year: [
					{required: true, message: '招标年份不能为空', trigger: 'blur'}
				],
				deptId: [
					{required: true, message: '招标部门不能为空', trigger: 'blur'}
				],
				inviteType:[
					{required: true, message: '招标类型不能为空', trigger: 'blur'}
				],
				codeNo: [
					{required: true, message: '项目编号不能为空', trigger: 'blur'}
				],
				beginTime: [
					{required: true, message: '开始时间不能为空', trigger: 'blur'}
				],
				endTime: [
					{required: true, message: '结束时间不能为空', trigger: 'blur'}
				]
			}
		}
	},
	mounted() {
		this.remoteMethod("");
	},
	methods: {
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
						res = await this.$API.invite.inviteRecord.insertInviteRecord.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.invite.inviteRecord.updateInviteRecord.post(this.form);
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
			this.form.title = data.title
			this.form.codeNo = data.codeNo
			this.form.inviteType = data.inviteType
			this.form.packageType = data.packageType
			this.form.year = data.year
			this.form.teamId = data.teamId
			this.form.joinEnt = data.joinEnt
			this.form.attachId = data.attachId
			this.form.deptId = data.deptId
			this.form.beginTime = data.beginTime
			this.form.endTime = data.endTime
			this.form.remark = data.remark
			if(this.form.joinEnt!=''){
				this.form.joinEnt = data.joinEnt.split(",");
			}
		},
	}
}
</script>

<style>
.customWidth {
	width: 60%;
}
</style>
