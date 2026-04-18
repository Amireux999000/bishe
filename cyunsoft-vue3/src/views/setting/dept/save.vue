<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" :width="500" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" :disabled="mode=='show'" ref="dialogForm" label-width="100px">
			<el-form-item label="上级部门" prop="parentId">
				<el-cascader v-model="form.parentId" :options="groups" :props="groupsProps" :show-all-levels="false" clearable style="width: 100%;"></el-cascader>
			</el-form-item>
			<el-form-item label="部门名称" prop="deptName">
				<el-input v-model="form.deptName" placeholder="请输入部门名称" clearable></el-input>
			</el-form-item>
			<el-form-item label="排序" prop="sortNo">
				<el-input-number v-model="form.sortNo" controls-position="right" :min="1" style="width: 100%;"></el-input-number>
			</el-form-item>
			<el-form-item label="别名" prop="alias">
				<el-input v-model="form.alias" placeholder="别名" clearable></el-input>
			</el-form-item>
			<el-form-item label="部门领导" prop="deptLead">
				<select-user-dialog v-model:accountId="form.deptLead" :mode="false"/>
			</el-form-item>
			<el-form-item label="分管领导" prop="chargeLead">
				<select-user-dialog v-model:accountId="form.chargeLead" :mode="false"/>
			</el-form-item>
			<el-form-item label="微信部门ID" prop="wDeptId">
				<el-input v-model="form.wDeptId" placeholder="微信部门ID" clearable></el-input>
			</el-form-item>
			<el-form-item label="钉钉部门ID" prop="dDeptId">
				<el-input v-model="form.dDeptId" placeholder="钉钉部门ID" clearable></el-input>
			</el-form-item>
			<el-form-item label="是否有效" prop="status">
				<el-switch v-model="form.status" active-value="0" inactive-value="1"></el-switch>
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
	import selectUserDialog from "@/views/module/selectUserDialog";

	export default {
		emits: ['success', 'closed'],
		components: {
			selectUserDialog
		},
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
					deptId:"",
					parentId: "",
					deptName: "",
					alias:"",
					sortNo: 0,
					status: "",
					wDeptId:"",
					dDeptId:"",
					deptLead:"",
					chargeLead:"",
					remark: ""
				},
				//验证规则
				rules: {
					sortNo: [
						{required: true, message: '请输入排序', trigger: 'change'}
					],
					deptName: [
						{required: true, message: '请输入部门名称'}
					]
				},
				//所需数据选项
				groups: [],
				groupsProps: {
					label:"deptName",
					value: "deptId",
					emitPath: false,
					checkStrictly: true
				}
			}
		},
		mounted() {
			this.getGroup()
		},
		methods: {
			//显示
			open(mode='add'){
				this.mode = mode;
				this.visible = true;
				return this
			},
			//加载树数据
			async getGroup(){
				var res = await this.$API.system.unitDept.list.get();
				this.groups = res.data;
			},
			//表单提交方法
			submit(){
				this.$refs.dialogForm.validate(async (valid) => {
					if (valid) {
						this.isSaveing = true;
						var res;
						if(this.mode=="add")
						{
							res = await this.$API.system.unitDept.insertUnitDept.post(this.form);
						}else if(this.mode=="edit")
						{
							res = await this.$API.system.unitDept.updateUnitDept.post(this.form);
						}
						this.isSaveing = false;
						if(res.code == 200){
							this.$emit('success')
							this.visible = false;
							this.$message.success(res.message)
						}else{
							this.$alert(res.message, "提示", {type: 'error'})
						}
					}
				})
			},
			//表单注入数据
			setData(data){
				this.form.deptId = data.deptId
				this.form.deptName = data.deptName
				this.form.alias = data.alias
				this.form.deptLead = data.deptLead
				this.form.chargeLead = data.chargeLead
				this.form.status = data.status
				this.form.sortNo = data.sortNo
				this.form.parentId = data.parentId
				this.form.wDeptId = data.wDeptId
				this.form.dDeptId = data.dDeptId
				this.form.remark = data.remark
				//可以和上面一样单个注入，也可以像下面一样直接合并进去
				//Object.assign(this.form, data)
			}
		}
	}
</script>

<style>
</style>
