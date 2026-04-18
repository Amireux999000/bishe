<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" :width="500" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="排序号">
				<el-input-number v-model="form.sortNo" clearable placeholder="排序号" style="width: 100%"></el-input-number>
			</el-form-item>
			<el-form-item label="文件夹名称" prop="folderName">
				<el-input v-model="form.folderName" clearable placeholder="文件夹名称"></el-input>
			</el-form-item>
			<el-form-item label="上级文件夹" prop="parentId">
				<el-cascader v-model="form.parentId" :options="personalFolder" :props="personalFolderProps" :show-all-levels="false" clearable style="width: 100%"></el-cascader>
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
				add: '新增文件夹',
				edit: '编辑文件夹'
			},
			visible: false,
			isSaveing: false,
			form: {
				sortNo:'',
				folderId:"",
				folderName: "",
				parentId: ""
			},
			rules: {
				folderName: [
					{required: true, message: '请输入文件夹名称'}
				]
			},
			personalFolder: [],
			personalFolderProps: {
				value: "folderId",
				label: "folderName",
				emitPath: false,
				checkStrictly: true
			}
		}
	},
	mounted() {
		this.getPersonalFolderTree()
	},
	methods: {
		//显示
		open(mode='add'){
			this.mode = mode;
			this.visible = true;
			return this;
		},
		//获取字典列表
		async getPersonalFolderTree(){
			var res = await this.$API.file.personalFile.getPersonalFolderTree.get();
			if(res.code==200)
			{
				this.personalFolder = [{folderId:"0",folderName:"请选择"}].concat(res.data);
			}else
			{
				this.personalFolder = [{folderId:"0",folderName:"请选择"}]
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
						res = await this.$API.file.personalFile.insertPersonalFileFolder.post(this.form);
					}else
					{
						res = await this.$API.file.personalFile.updatePersonalFileFolder.post(this.form);
					}
					this.isSaveing = false;
					if(res.code == 200){
						this.$emit('success', this.form)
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
			this.form.folderId = data.folderId
			this.form.folderName = data.folderName
			this.form.parentId = data.parentId
			//可以和上面一样单个注入，也可以像下面一样直接合并进去
			//Object.assign(this.form, data)
		}
	}
}
</script>

<style>
</style>
