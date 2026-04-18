<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" :width="500" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" :disabled="mode=='show'" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="排序号" prop="sortNo">
				<el-input-number v-model="form.sortNo" controls-position="right" :min="1" style="width: 100%;"></el-input-number>
			</el-form-item>
			<el-form-item label="网站图标" prop="logo">
				<sc-upload
					v-model="form.logo"
					:apiObj="apiObj"
					title="Logo尺寸100*100"
					:limit="1"
				></sc-upload>
			</el-form-item>
			<el-form-item label="网站名称" prop="webTitle">
				<el-input v-model="form.webTitle" placeholder="网站名称" maxlength="45" clearable></el-input>
			</el-form-item>
			<el-form-item label="网站地址" prop="webSite">
				<el-input v-model="form.webSite" placeholder="网站地址" maxlength="180" clearable></el-input>
			</el-form-item>
			<el-form-item label="是否启用" prop="status">
				<el-switch v-model="form.status" active-value="1" inactive-value="0"></el-switch>
			</el-form-item>
			<el-form-item label="人员权限" prop="userRole">
				<select-user-dialog v-model:accountId="form.userRole" :mode="true"/>
			</el-form-item>
			<el-form-item label="部门权限">
				<select-dept-dialog v-model:deptId="form.deptRole" :mode="true"/>
			</el-form-item>
			<el-form-item label="职务权限">
				<select-user-level-dialog v-model:levelId="form.levelRole" :mode="true"/>
			</el-form-item>

		</el-form>
		<template #footer>
			<el-button @click="visible=false">取 消</el-button>
			<el-button v-if="mode!='show'" type="primary" :loading="isSaveing" @click="submit()">确 定</el-button>
		</template>
	</el-dialog>

</template>
<script>
import selectUserDialog from "@/views/module/selectUserDialog";
import selectDeptDialog from "@/views/module/selectDeptDialog";
import selectUserLevelDialog from "@/views/module/selectUserLevelDialog";
export default {
	emits: ['success', 'closed'],
	components: {
		selectUserLevelDialog,
		selectUserDialog,
		selectDeptDialog,
	},
	data() {
		return {
			dialog: {
				isShow: false
			},
			visible: false,
			isSaveing: false,
			isShowMsg: false,
			mode: "add",
			titleMap: {
				add: '创建网址',
				edit: '编辑网址',
				show: '查看'
			},
			apiObj: this.$API.file.uploadImg,
			form: {
				sortNo: 1,
				recordId: '',
				logo: '',
				webTitle: '',
				webSite: "",
				webType: "0",
				status: "1",
				userRole: "",
				deptRole: "",
				levelRole: ""

			},
			options: [{
				value: '0',
				label: '请选择'
			}],
			rules: {
				webTitle: [
					{required: true, message: '网站标题不能为空', trigger: 'blur'}
				],
				webSite:[
					{required: true, message: '网站地址不能为空', trigger: 'blur'}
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
						res = await this.$API.info.sysWebSite.insert.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.info.sysWebSite.update.post(this.form);
					}
					this.isSaveing = false;
					if (res.code == 200) {
						this.$emit('success')
						this.$message.success("操作成功")
					} else {
						this.$alert(res.message, "提示", {type: 'error'})
					}
					this.visible = false;
				}
			})
		},
		setData(data) {
			this.form.recordId = data.recordId
			this.form.logo = data.logo
			this.form.sortNo = data.sortNo
			this.form.status = data.status
			this.form.webTitle = data.webTitle
			this.form.webSite = data.webSite
			this.form.userRole = data.userRole
			this.form.deptRole = data.deptRole
			this.form.levelRole = data.levelRole
		},
	}
}
</script>

<style>
</style>
