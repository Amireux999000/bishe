<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" :width="400" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="项目名称" prop="title">
				<el-input v-model="form.title" placeholder="项目名称" maxlength="48" clearable></el-input>
			</el-form-item>
			<el-form-item label="排序号" prop="sortNo">
				<el-input-number v-model="form.sortNo" :min="1" style="width: 100%;"></el-input-number>
			</el-form-item>
			<el-form-item label="用户权限" prop="userRole">
				<select-user-dialog v-model:accountId="form.userRole" :mode="true"/>
			</el-form-item>
			<el-form-item label="部门权限" prop="deptRole">
				<select-dept-dialog v-model:deptId="form.deptRole" :mode="true"/>
			</el-form-item>
			<el-form-item label="行政权限" prop="levelRole">
				<select-user-level-dialog v-model:levelId="form.levelRole" :mode="true"/>
			</el-form-item>
			<el-form-item label="是否启用" prop="status">
				<el-switch v-model="form.status" :active-value="1" :inactive-value="0"></el-switch>
			</el-form-item>
			<el-form-item label="项目说明">
				<el-input type="textarea" :rows="2" maxlength="380" placeholder="项目说明" v-model="form.remark"></el-input>
			</el-form-item>
		</el-form>
		<template #footer>
			<el-button @click="visible=false">取 消</el-button>
			<el-button type="primary" :loading="isSaveing" @click="submit()">保 存</el-button>
		</template>
	</el-dialog>
</template>

<script>

import selectUserDialog from "@/views/module/selectUserDialog.vue";
import selectDeptDialog from "@/views/module/selectDeptDialog.vue";
import selectUserLevelDialog from "@/views/module/selectUserLevelDialog.vue";

export default {
	components: {
		selectUserLevelDialog,
		selectDeptDialog,
		selectUserDialog
	},
	emits: ['success', 'closed'],
	data() {
		return {
			mode: "add",
			titleMap: {
				add: '新增大屏项目',
				edit: '编辑大屏项目'
			},
			form: {
				proId: "",
				title: "",
				sortNo:1,
				userRole: "",
				deptRole: "",
				levelRole: "",
				status: "",
				remark:""
			},
			rules: {
				title: [
					{required: true, message: '项目标题不能为空'}
				]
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
					if(this.mode=="add")
					{
						this.isSaveing = true;
						res = await this.$API.bigdata.bigDataPro.insertBigDataPro.post(this.form);
						this.isSaveing = false;
					}else if(this.mode=="edit")
					{
						this.isSaveing = true;
						res = await this.$API.bigdata.bigDataPro.updateBigDataPro.post(this.form);
						this.isSaveing = false;
					}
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
		//表单注入数据
		setData(data) {
			this.form.proId = data.proId
			this.form.title = data.title
			this.form.sortNo = data.sortNo
			this.form.userRole = data.userRole
			this.form.deptRole = data.deptRole
			this.form.levelRole = data.levelRole
			this.form.status = data.status
			this.form.remark = data.remark
		}
	}
}
</script>

<style>
</style>
