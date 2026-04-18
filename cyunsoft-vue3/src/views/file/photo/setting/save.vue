<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" :width="400" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="排序号" prop="sortNo">
				<el-input-number v-model="form.sortNo" controls-position="right" :min="1" style="width: 100%;"></el-input-number>
			</el-form-item>
			<el-form-item label="相册名称" prop="photoTitle" maxlength="50">
				<el-input v-model="form.photoTitle" placeholder="相册名称" clearable></el-input>
			</el-form-item>
			<el-form-item label="服务器目录" prop="rootPath">
				<el-input v-model="form.rootPath" placeholder="服务器目录" clearable></el-input>
			</el-form-item>
			<el-form-item label="用户权限" prop="userRole">
				<select-user-dialog v-model:accountId="form.userRole" :mode="true"/>
			</el-form-item>
			<el-form-item label="部门权限" prop="deptRole">
				<select-dept-dialog v-model:deptId="form.deptRole" :mode="true"/>
			</el-form-item>
			<el-form-item label="职务权限" prop="levelRole">
				<select-user-level-dialog v-model:levelId="form.levelRole" :mode="true"/>
			</el-form-item>
			<el-form-item label="管理人员" prop="manageUser">
				<select-user-dialog v-model:accountId="form.manageUser" :mode="true"/>
			</el-form-item>
			<el-form-item label="相册说明">
				<el-input type="textarea" :rows="2" maxlength="100" placeholder="相册说明" v-model="form.remark"></el-input>
			</el-form-item>
		</el-form>
		<template #footer>
			<el-button @click="visible=false">取 消</el-button>
			<el-button type="primary" :loading="isSaveing" @click="submit()">保 存</el-button>
		</template>
	</el-dialog>
</template>

<script>
import selectUserDialog from "@/views/module/selectUserDialog";
import selectDeptDialog from "@/views/module/selectDeptDialog";
import selectUserLevelDialog from "@/views/module/selectUserLevelDialog";

export default {
	components: {
		selectUserLevelDialog,
		selectUserDialog,
		selectDeptDialog,
	},
	emits: ['success', 'closed'],
	data() {
		return {
			mode: "add",
			titleMap: {
				add: '创建相册',
				edit: '修改相册'
			},
			form: {
				photoId: "",
				photoTitle: "",
				sortNo: "",
				rootPath: "",
				userRole: "",
				deptRole: "",
				levelRole: "",
				manageUser: "",
				status: '1',
				remark: ''
			},
			rules: {
				photoTitle: [
					{required: true, message: '相册名称不能为空'}
				],
				rootPath: [
					{required: true, message: '服务器目录不能为空'}
				],
			},
			visible: false,
			isSaveing: false,
		}
	},
	mounted() {

	},
	methods: {
		//显示
		open(mode = 'add') {
			this.mode = mode;
			this.visible = true;
			return this;
		},
		//表单提交方法
		submit() {
			this.$refs.dialogForm.validate(async (valid) => {
				if (valid) {
					var res;
					if (this.mode == "add") {
						this.isSaveing = true;
						res = await this.$API.file.photo.insert.post(this.form);
						this.isSaveing = false;
					} else if (this.mode == "edit") {
						this.isSaveing = true;
						res = await this.$API.file.photo.update.post(this.form);
						this.isSaveing = false;
					}
					if (res.code == 200) {
						this.$emit('success', this.form, this.mode)
						this.visible = false;
						this.$message.success("操作成功")
					} else {
						this.$alert(res.message, "提示", {type: 'error'})
					}
				}
			})
		},
		//表单注入数据
		setData(data) {
			this.form.photoId = data.photoId
			this.form.photoTitle = data.photoTitle
			this.form.sortNo = data.sortNo
			this.form.rootPath = data.rootPath
			this.form.userRole = data.userRole
			this.form.deptRole = data.deptRole
			this.form.levelRole = data.levelRole
			this.form.status = data.status
			this.form.manageUser = data.manageUser
			this.form.remark = data.remark
		}
	}
}
</script>

<style>
</style>
