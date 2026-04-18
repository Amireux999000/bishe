<template>
	<el-dialog title="调拨确认对话框" v-model="visible" :width="500" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="80px" label-position="left">
			<el-form-item label="资产名称">{{ assetsName }}</el-form-item>
			<el-form-item label="资产编号">{{ assetsCode }}</el-form-item>
			<el-form-item label="品牌">{{ brand }}</el-form-item>
			<el-form-item label="型号">{{ model }}</el-form-item>
			<el-form-item label="原部门" prop="usedDept">
				{{ownDeptName}}
			</el-form-item>
			<el-form-item label="调拨部门" prop="usedDept">
				{{usedDeptName}}
			</el-form-item>
			<el-form-item label="备注说明">
				<el-input v-model="form.remark" type="textarea" placeholder="备注说明" maxlength="180" clearable></el-input>
			</el-form-item>
		</el-form>
		<template #footer>
			<el-button @click="visible=false">取 消</el-button>
			<el-button type="primary" :loading="isSaveing" @click="submit()">调 拨</el-button>
		</template>
	</el-dialog>
</template>

<script>
export default {
	components: {
	},
	emits: ['success', 'closed'],
	data() {
		return {
			visible: false,
			isSaveing: false,
			title:'',
			assetsName: '',
			assetsCode: '',
			ownDeptName:'',
			usedDeptName: '',
			brand:'',
			model:'',
			form: {
				assetsId:'',
				applyId:'',
				remark:""
			},
			rules: {
			},
		}
	},
	mounted() {
	},
	methods: {
		//显示
		open() {
			this.visible = true;
			return this;
		},
		//表单提交方法
		submit() {
			this.$refs.dialogForm.validate(async (valid) => {
				if (valid) {
					this.isSaveing = true;
					var res = await this.$API.office.fixed.addFixedAssetsAllocation.post(this.form);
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
		//表单注入数据
		setData(data) {
			this.form.assetsId=data.assetsId
			this.applyId = data.applyId
			this.brand = data.brand
			this.model = data.model
			this.assetsName = data.assetsName
			this.assetsCode = data.assetsCode
			this.form.applyId = data.applyId
			this.usedDeptName = data.usedDeptName
			this.ownDeptName = data.ownDeptName
		}
	}
}
</script>

<style>
</style>
