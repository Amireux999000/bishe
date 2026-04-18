<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" :width="400" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="仓库名称" prop="storageName">
				<el-input v-model="form.storageName" placeholder="仓库名称" maxlength="48" clearable></el-input>
			</el-form-item>
			<el-form-item label="排序号" prop="sortNo">
				<el-input-number v-model="form.sortNo" controls-position="right" :min="1" style="width: 100%;"></el-input-number>
			</el-form-item>
			<el-form-item label="仓库位置" prop="position">
				<el-input v-model="form.position" placeholder="仓库位置" clearable maxlength="200"></el-input>
			</el-form-item>
			<el-form-item label="仓库管理员" prop="manager">
				<select-user-dialog v-model:accountId="form.manager" :mode="false"/>
			</el-form-item>
			<el-form-item label="联系电话" prop="tel">
				<el-input v-model="form.tel" placeholder="联系电话" clearable maxlength="40"></el-input>
			</el-form-item>
			<el-form-item label="是否启用" prop="status">
				<el-switch v-model="form.status" active-value="1" inactive-value="0"></el-switch>
			</el-form-item>
			<el-form-item label="备注说明">
				<el-input type="textarea" :rows="2" maxlength="180" placeholder="备注说明" v-model="form.remark"></el-input>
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
export default {
	components: {
		selectUserDialog
	},
	emits: ['success', 'closed'],
	data() {
		return {
			mode: "add",
			titleMap: {
				add: '创建仓库',
				edit: '编辑仓库'
			},
			form: {
				storageId: "",
				storageName: "",
				sortNo:"",
				position: "",
				tel:"",
				remark: "",
				manager: "",
				status: "1"
			},
			rules: {
				storageName: [
					{required: true, message: '仓库名称不能为空'}
				],
				position: [
					{required: true, message: '仓库位置不能为空'}
				],
				manager: [
					{required: true, message: '请选择仓库管理员'}
				],
				sortNo: [
					{required: true, message: '请输入排序', trigger: 'change'}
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
					if(this.mode=="add")
					{
						this.isSaveing = true;
						res = await this.$API.office.fixed.insertFixedAssetsStorage.post(this.form);
						this.isSaveing = false;
					}else if(this.mode=="edit")
					{
						this.isSaveing = true;
						res = await this.$API.office.fixed.updateFixedAssetsStorage.post(this.form);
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
			this.form.storageId = data.storageId
			this.form.storageName = data.storageName
			this.form.sortNo = data.sortNo
			this.form.tel = data.tel
			this.form.position = data.position
			this.form.manager = data.manager
			this.form.remark = data.remark
			this.form.status = data.status
		}
	}
}
</script>

<style>
</style>
