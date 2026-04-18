<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" :width="400" destroy-on-close @closed="$emit('closed')">
		<el-container v-loading="loading">
			<el-main style="padding:0 20px 20px 20px">
				<el-form ref="dialogForm" :model="form" :rules="rules" label-width="100px" label-position="left">
					<el-form-item label="排序号">
						<el-input-number v-model="form.sortNo" placeholder="排序号"></el-input-number>
					</el-form-item>
					<el-form-item label="直属上级" prop="parentId">
						<sc-select v-model="form.parentId" :apiObj="$API.system.userLevel.getUserLevelForSelect" clearable filterable style="width: 100%" placeholder="直属上级"></sc-select>
						<div class="el-form-item-msg">当前行政别级的直属上级,此处设置主要用于流程的行政级步骤检索。</div>
					</el-form-item>
					<el-form-item label="职务名称" prop="levelName">
						<el-input v-model="form.levelName" placeholder="职务名称" maxlength="20"></el-input>
					</el-form-item>
					<el-form-item label="备注说明">
						<el-input v-model="form.remark" placeholder="备注说明" type="textarea" maxlength="3870"></el-input>
					</el-form-item>
				</el-form>
			</el-main>
		</el-container>
		<el-footer style="text-align: center">
			<el-button type="primary" :loading="isSaveing" @click="submit">保存</el-button>
			<el-button @click="visible=false">取消</el-button>
		</el-footer>
	</el-dialog>
</template>

<script>
export default {
	emits: ['success', 'closed'],
	data() {
		return {
			loading: false,
			mode: "add",
			titleMap: {
				add: '新增',
				edit: '编辑'
			},
			form: {
				levelId:"",
				sortNo:0,
				levelName:'',
				parentId:'',
				remark:''
			},
			visible: false,
			isSaveing: false,
			rules: {
				levelName: [
					{required: true, message: '职务名称不能为空', trigger: 'blur'}
				]
			},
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
					this.isSaveing = true;
					var res;
					if(this.mode=="add")
					{
						res = await this.$API.system.userLevel.insert.post(this.form);
					}else if(this.mode=="edit")
					{
						res = await this.$API.system.userLevel.update.post(this.form);
					}
					this.isSaveing = false;
					if (res.code == 200) {
						this.$emit('success')
						this.visible = false;
						this.$message.success(res.message)
					} else {
						this.$alert(res.message, "提示", {type: 'error'})
					}
				}
			})
		},
		//表单注入数据
		setData(data) {
			this.form.levelId=data.levelId;
			this.form.sortNo=data.sortNo;
			this.form.levelName=data.levelName;
			if(data.parentId==0)
			{
				this.form.parentId = "";
			}else{
				this.form.parentId = data.parentId;
			}
			this.form.remark=data.remark
		},
	}
}
</script>

<style>
</style>
