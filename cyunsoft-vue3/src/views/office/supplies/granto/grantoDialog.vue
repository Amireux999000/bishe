<template>
	<el-dialog title="物资发放对话框" v-model="visible" :width="500" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="80px" label-position="left">
			<el-form-item label="申请标题">{{title}}</el-form-item>
			<el-form-item label="物资名称">{{suppliesName}}/{{brand}}/{{model}}</el-form-item>
			<el-form-item label="待发放">{{quantity}}/{{unitName}}</el-form-item>
			<el-form-item label="使用人">{{usedUserName}}</el-form-item>
			<el-form-item label="申请说明">{{remark}}</el-form-item>
			<el-divider>物资发放</el-divider>
			<el-form-item label="发放数量" prop="quantity">
				<el-input-number v-model="form.quantity" placeholder="发放数量" clearable></el-input-number>
			</el-form-item>
			<el-form-item label="接收人" prop="getUser">
				<select-user-dialog v-model:accountId="form.getUser" :mode="false"/>
			</el-form-item>
			<el-form-item label="发放备注">
				<el-input v-model="form.remark" type="textarea" placeholder="发放备注" maxlength="180" clearable></el-input>
			</el-form-item>
		</el-form>
		<template #footer>
			<el-button @click="visible=false" >取 消</el-button>
			<el-button type="primary" :loading="isSaveing" @click="submit()">保 存</el-button>
		</template>
	</el-dialog>
</template>

<script>
import selectUserDialog from "@/views/module/selectUserDialog";
export default {
	components: {
		selectUserDialog
	},
	emits: ['success', 'closed'],
	data() {
		return {
			visible: false,
			isSaveing: false,
			zs:0,
			title:'',
			quantity:0,
			suppliesName:"",
			brand:"",
			unitName:"",
			model:"",
			usedUserName:"",
			remark:"",
			form: {
				applyId:'',
				quantity: 0,
				getUser:'',
				remark:""
			},
			rules: {
				quantity: [
					{required: true, message: '审批数量不能为空！'}
				]
			},
		}
	},
	mounted() {
	},
	methods: {
		//显示
		open(){
			this.visible = true;
			return this;
		},
		//表单提交方法
		submit(){
			this.$refs.dialogForm.validate(async (valid) => {
				if (valid) {
					if (this.form.quantity > this.quantity) {
						this.$alert("发放数量不能大于申请数量", "提示", {type: 'error'})
					}else
					{
						this.isSaveing = true;
						var res = await this.$API.office.officeSupplies.insertOfficeSuppliesGrant.post(this.form);
						this.isSaveing = false;
						if(res.code == 200){
							this.$emit('success')
							this.visible = false;
							this.$message.success("操作成功")
						}else{
							this.$alert(res.message, "提示", {type: 'error'})
						}
					}
				}
			})
		},
		//表单注入数据
		setData(data){
			this.zs = data.zs
			this.title = data.title
			this.brand = data.brand
			this.unitName = data.unitName
			if(data.zs)
			{
				this.quantity = data.quantity-data.zs
			}else
			{
				this.quantity = data.quantity
			}
			this.remark = data.remark
			this.model = data.model
			this.usedUserName = data.usedUserName
			this.suppliesName = data.suppliesName
			this.form.applyId = data.applyId
			this.form.approvalQuantity = data.quantity
		}
	}
}
</script>

<style>
</style>
