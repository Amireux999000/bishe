<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" :width="500" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" :disabled="mode=='show'" ref="dialogForm" label-width="100px">
		  <el-form-item label="排序" prop="sortNo">
			<el-input-number v-model="form.sortNo" controls-position="right" :min="1" style="width: 100%;"></el-input-number>
		  </el-form-item>
		  <el-form-item label="分类名称" prop="name">
			<el-input v-model="form.name" placeholder="分类名称" clearable></el-input>
		  </el-form-item>
		  <el-form-item label="所属分类" prop="parentId">
				<el-cascader v-model="form.parentId" :options="groups" :props="groupsProps" :show-all-levels="false" clearable style="width: 100%;"></el-cascader>
			</el-form-item>
			<el-form-item label="管理员" prop="manager">
				<select-user-dialog v-model:accountId="form.manager" :mode="false"/>
			</el-form-item>
			<el-form-item label="是否有效" prop="status">
				<el-switch v-model="form.status" active-value="1" inactive-value="0"></el-switch>
			</el-form-item>
			<el-form-item label="备注" prop="remark">
				<el-input v-model="form.remark" maxlength="280" clearable type="textarea"></el-input>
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
					add: '新增档案分类',
					edit: '编辑档案分类',
					show: '查看'
				},
				visible: false,
				isSaveing: false,
				//表单数据
				form: {
          			sortId:"",
					parentId: "",
					name: "",
					sortNo: 0,
					manager:'',
					status: "1",
					remark: ""
				},
				//验证规则
				rules: {
					sortNo: [
						{required: true, message: '请输入排序', trigger: 'change'}
					],
					sortName: [
						{required: true, message: '分类名称不能为空'}
					]
				},
				//所需数据选项
				groups: [],
				groupsProps: {
					label:"name",
					value: "sortId",
					emitPath: false,
					checkStrictly: true
				}
			}
		},
		mounted() {
			this.getArchivesSortTree()
		},
		methods: {
			//显示
			open(mode='add'){
				this.mode = mode;
				this.visible = true;
				return this
			},
			//加载树数据
			async getArchivesSortTree(){
				var res = await this.$API.archives.archivesSort.getArchivesSortTree.get();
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
							res = await this.$API.archives.archivesSort.insertArchivesSort.post(this.form);
						}else if(this.mode=="edit")
						{
							res = await this.$API.archives.archivesSort.updateArchivesSort.post(this.form);
						}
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
			},
			//表单注入数据
			setData(data){
				this.form.sortId = data.sortId
				this.form.name = data.name
				this.form.parentId = data.parentId
				this.form.manager = data.manager
				this.form.status = data.status
				this.form.sortNo = data.sortNo
				this.form.parentId = data.parentId
				this.form.remark = data.remark
			}
		}
	}
</script>

<style>
</style>
