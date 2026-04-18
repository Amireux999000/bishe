<template>
	<el-dialog v-model="visible" title="流程创建" :width="500" destroy-on-close @closed="$emit('closed')">
			<el-form :model="form" :rules="rules" :disabled="mode=='show'" ref="dialogForm" label-width="100px">
			<el-form-item label="流程标题" prop="flowTitle">
				<el-input v-model="form.flowTitle" placeholder="流程标题" clearable maxlength="90"></el-input>
			</el-form-item>
			<el-row :gutter="15">
			<el-col :lg="12">
				<el-form-item label="是否关注">
					<el-checkbox v-model="form.follow" true-label></el-checkbox>
				</el-form-item>
			</el-col>
			<el-col :lg="12">
				<el-form-item label="紧急程度">
					<el-select v-model="form.urgency">
						<el-option v-for="item in options" :key="item.value" :label="item.label" :value="item.value">
						</el-option>
					</el-select>
				</el-form-item>
			</el-col>
			</el-row>
		</el-form>

		<template #footer>
			<el-button @click="visible=false" >取 消</el-button>
			<el-button v-if="mode!='show'" type="primary" :loading="isSaveing" @click="submit()">确 定</el-button>
		</template>
	</el-dialog>
</template>
<script>
export default {
	emits: ['success', 'closed'],
	data() {
		return {
			visible: false,
			isSaveing: false,
			options:[
				{value:'0',label:'一般'},
				{value: '1',label:'紧急'},
				{value: '2',label:'加急'}
			],
			
			form:{
				flowId:'',
				flowTitle:'',
				urgency:'0',
				follow:false
			},
			rules:{
				flowTitle: [
					{required: true, message: '请输入流程标题'}
				]
			}

		}
	},
	mounted() {
	},
	methods:{
		open(){
			this.visible = true;
			return this;
		},
		async getDocNumByBpmFlow(){
			var res = await this.$API.bpm.bpmFlow.getDocNumByBpmFlow.get({flowId:this.form.flowId});
			if (res.code == 200) {
				this.form.flowTitle=res.data.flowTitle;
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		submit(){
			this.$refs.dialogForm.validate(async (valid) => {
				if (valid) {
					this.isSaveing = true;
					this.$nextTick(() => {
						this.$router.replace({
							path: '/bpm/handle/dowork',
							query:{
								flowId:this.form.flowId,
								opType:'start',
								flowTitle:this.form.flowTitle
							}
						})
					})
				}
			})
		},
		setData(data)
		{
			this.form.flowId = data.flowId
			this.getDocNumByBpmFlow();
		}
	}
}
</script>
