<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" :width="500" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" :disabled="mode=='show'" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="排序" prop="sort">
				<el-input-number v-model="form.sortNo" :min="1" style="width: 100%;"></el-input-number>
			</el-form-item>
			<el-form-item label="模块名称" prop="moduleName">
				<el-input v-model="form.moduleName" maxlength="50" clearable></el-input>
			</el-form-item>
			<el-form-item label="模块标识" prop="module">
				<el-input v-model="form.module" maxlength="50" clearable></el-input>
			</el-form-item>
			<el-form-item label="是否启用" prop="status">
				<el-switch v-model="form.status" active-value="1" inactive-value="0"></el-switch>
			</el-form-item>
			<el-form-item label="备注" prop="remark">
				<el-input v-model="form.remark" maxlength="150" clearable type="textarea"></el-input>
			</el-form-item>
		</el-form>
		<template #footer>
			<el-button @click="visible=false" >取 消</el-button>
			<el-button v-if="mode!='show'" type="primary" :loading="isSaveing" @click="submit()">保 存</el-button>
		</template>
	</el-dialog>
</template>

<script>
	export default {
		emits: ['success', 'closed'],
		data() {
			return {
				mode: "add",
				titleMap: {
					add: '新增',
					edit: '编辑',
					show: '查看'
				},
				visible: false,
				isSaveing: false,
				form: {
					recordId:"",
					sortNo: 1,
					module: "",
					moduleName: "",
					status: 1,
					remark: ""
				},
				//验证规则
				rules: {
					sortNo: [
						{required: true, message: '请输入排序', trigger: 'change'}
					],
					moduleName: [
						{required: true, message: '模块名称不能为空'}
					],
					module: [
						{required: true, message: '模块标识不能为空'}
					]
				}
			}
		},
		mounted() {

		},
		methods: {
			//显示
			open(mode='add'){
				this.mode = mode;
				this.visible = true;
				return this
			},
			//表单提交方法
			submit(){
				if(this.mode=="add")
				{
					this.$refs.dialogForm.validate(async (valid) => {
						if (valid) {
							this.isSaveing = true;
							var res = await this.$API.system.userOptRole.insert.post(this.form);
							this.isSaveing = false;
							if(res.code == 200){
								this.$emit('success', this.form, this.mode)
								this.visible = false;
								this.$message.success("操作成功")
							}else{
								this.$alert(res.message, "提示", {type: 'error'})
							}
						}
					})
				}else if(this.mode=="edit")
				{
					this.$refs.dialogForm.validate(async (valid) => {
						if (valid) {
							this.isSaveing = true;
							var res = await this.$API.system.userOptRole.update.post(this.form);
							this.isSaveing = false;
							if(res.code == 200){
								this.$emit('success', this.form, this.mode)
								this.visible = false;
								this.$message.success("操作成功")
							}else{
								this.$alert(res.message, "提示", {type: 'error'})
							}
						}
					})
				}
			},
			setData(data){
				this.form.recordId = data.recordId
				this.form.sortNo = data.sortNo
				this.form.moduleName = data.moduleName
				this.form.module = data.module
				this.form.status = data.status
				this.form.remark = data.remark
			}
		}
	}
</script>

<style>
</style>
