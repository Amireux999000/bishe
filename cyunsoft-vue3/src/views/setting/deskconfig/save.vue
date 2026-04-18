<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" :width="500" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" :disabled="mode=='show'" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="排序" prop="sort">
				<el-input-number v-model="form.sortNo" :min="1" style="width: 100%;"></el-input-number>
			</el-form-item>
			<el-form-item label="图标" prop="icon">
				<sc-icon-select v-model="form.icon" clearable></sc-icon-select>
			</el-form-item>
			<el-form-item label="模块名称" prop="title">
				<el-input v-model="form.title" placeholder="模块名称" clearable></el-input>
			</el-form-item>
			<el-form-item label="模块标识" prop="mKey">
				<el-input v-model="form.mKey" placeholder="模块标识" clearable></el-input>
			</el-form-item>
			<el-form-item label="模块描述" prop="description">
				<el-input v-model="form.description" placeholder="模块描述" clearable></el-input>
			</el-form-item>
			<el-form-item label="是否可用" prop="status">
				<el-switch v-model="form.status" active-value="1" inactive-value="0"></el-switch>
			</el-form-item>
			<el-form-item label="备注" prop="remark">
				<el-input v-model="form.remark" maxlength="150" placeholder="备注" clearable type="textarea"></el-input>
			</el-form-item>
		</el-form>
		<template #footer>
			<el-button @click="visible=false" >取 消</el-button>
			<el-button v-if="mode!='show'" type="primary" :loading="isSaveing" @click="submit()">保 存</el-button>
		</template>
	</el-dialog>
</template>

<script>
	import scIconSelect from "@/components/scIconSelect";

	export default {
		components: {
			scIconSelect
		},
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
				//表单数据
				form: {
					deskConfigId:"",
					icon:"",
					title: "",
					mKey: "",
					sortNo: 1,
					status: 1,
					remark: ""
				},
				//验证规则
				rules: {
					sortNo: [
						{required: true, message: '请输入排序', trigger: 'change'}
					],
					title: [
						{required: true, message: '请输入模块名称'}
					],
					mKey: [
						{required: true, message: '请输入模块标识'}
					],
					description:[
						{required: true, message: '请输入模块描述'}
					],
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
							var res = await this.$API.system.sysDeskConfig.insert.post(this.form);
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
							var res = await this.$API.system.sysDeskConfig.update.post(this.form);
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
				this.form.deskConfigId = data.deskConfigId
				this.form.icon = data.icon
				this.form.mKey = data.key
				this.form.title = data.title
				this.form.description = data.description
				this.form.sortNo = data.sortNo
				this.form.status = data.status
				this.form.remark = data.remark
			}
		}
	}
</script>

<style>
</style>
