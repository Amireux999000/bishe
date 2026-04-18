<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" :width="330" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="80px" label-position="left">
			<el-form-item label="排序号">
				<el-input-number v-model="form.sortNo" clearable placeholder="排序号"></el-input-number>
			</el-form-item>
			<el-form-item label="分类名称" prop="sortName">
				<el-input v-model="form.sortName" clearable placeholder="分类名称" maxlength="40"></el-input>
			</el-form-item>
			<el-form-item label="父路径" prop="parentId">
				<el-cascader v-model="form.parentId" :options="officeSuppliesSort" :props="officeSuppliesSortProps" :show-all-levels="false" style="width: 100%" clearable></el-cascader>
			</el-form-item>
		</el-form>
		<template #footer>
			<el-button @click="visible=false" >取 消</el-button>
			<el-button type="primary" :loading="isSaveing" @click="submit()">保 存</el-button>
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
				add: '新增分类',
				edit: '编辑分类'
			},
			visible: false,
			isSaveing: false,
			form: {
				sortNo:'',
				sortId:"",
				sortName: "",
				parentId: ""
			},
			rules: {
				sortName: [
					{required: true, message: '请输入分类名称'}
				]
			},
			officeSuppliesSort: [],
			officeSuppliesSortProps: {
				value: "sortId",
				label: "sortName",
				emitPath: false,
				checkStrictly: true
			}
		}
	},
	mounted() {
		this.getOfficeSuppliesSortGroup()
	},
	methods: {
		//显示
		open(mode='add'){
			this.mode = mode;
			this.visible = true;
			return this;
		},
		async getOfficeSuppliesSortGroup() {
			var res = await this.$API.office.officeSupplies.getOfficeSuppliesSortTree.get();
			if(res.code==200)
			{
				this.officeSuppliesSort = res.data;
			}
		},
		//表单提交方法
		submit(){
			this.$refs.dialogForm.validate(async (valid) => {
				if (valid) {
					this.isSaveing = true;
					var res
					if(this.mode=="add")
					{
						res = await this.$API.office.officeSupplies.insertOfficeSuppliesSort.post(this.form);
					}else
					{
						res = await this.$API.office.officeSupplies.updateOfficeSuppliesSort.post(this.form);
					}
					this.isSaveing = false;
					if(res.code == 200){
						this.$emit('success')
						this.visible = false;
						this.$message.success("操作成功")
					}else{
						this.$alert(res.message, "提示", {type: 'error'})
					}
				}
			})
		},
		//表单注入数据
		setData(data){
			this.form.sortNo = data.sortNo
			this.form.sortId = data.sortId
			this.form.sortName = data.sortName
			this.form.parentId = data.parentId
			//可以和上面一样单个注入，也可以像下面一样直接合并进去
			//Object.assign(this.form, data)
		}
	}
}
</script>

<style>
</style>
