<template>
	<el-dialog title="完成确认对话框" v-model="visible" :width="500" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" :disabled="mode=='show'" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="事件标题" prop="title">{{title}}</el-form-item>
			<el-form-item label="完成日期" prop="finishTime">
				<el-date-picker :disabled-date="publishDateAfter" v-model="form.finishTime" placeholder="完成日期" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
			</el-form-item>
			<el-form-item label="备注说明" prop="finishRemark">
				<el-input v-model="form.finishRemark" maxlength="380" clearable type="textarea"></el-input>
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
	components: {
	},
	emits: ['success', 'closed'],
	data() {
		return {
			visible: false,
			isSaveing: false,
			title:'',
			//表单数据
			form: {
				supervisionId:'',
				finishTime:'',
				finishRemark:''
			},
			//验证规则
			rules: {
				finishTime: [
					{required: true, message: '完成时间不能为空'}
				],
			}
		}
	},
	mounted() {
	},
	methods: {
		publishDateAfter(time){
			return time.getTime()<(Date.now()-24*60*60*1000)
		},
		//显示
		open(){
			this.visible = true;
			return this
		},
		//表单提交方法
		submit(){
			this.$refs.dialogForm.validate(async (valid) => {
				if (valid) {
					this.isSaveing = true;
					var res = await this.$API.supervision.supervision.setFinishStatus.post(this.form);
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
		setData(data) {
			this.form.supervisionId = data.supervisionId
			this.title = data.title
		}
	}
}
</script>

<style>
</style>
