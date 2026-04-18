<template>
	<el-dialog title="收款对话框" v-model="visible" width="600px" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="收款凭证" prop="voucherNo">
						<el-input v-model="form.voucherNo" placeholder="收款凭证" clearable></el-input>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="收款金额" prop="amount">
						<el-input v-model="form.amount" placeholder="收款金额" clearable type="number">
							<template #append>
								元
							</template>
						</el-input>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="收款日期" prop="payeeTime">
						<el-date-picker v-model="form.payeeTime" placeholder="收款日期" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="收款方式" prop="payeeType">
						<sc-select v-model="form.payeeType" :params="{code:'payeeType'}" :apiObj="$API.system.sysDic.getSysDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="收款种类" prop="payReceivedType">
						<sc-select v-model="form.payReceivedType" :params="{code:'payReceivedType'}" :apiObj="$API.system.sysDic.getSysDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="收款人" prop="payee">
						<select-user-dialog v-model:accountId="form.payee" :mode="false"/>
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item label="备注">
				<el-input v-model="form.remark" placeholder="收款备注" maxlength="380" clearable type="textarea"></el-input>
			</el-form-item>
		</el-form>
		<template #footer>
			<el-button @click="visible=false">取 消</el-button>
			<el-button type="primary" :loading="isSaveing" @click="submit()">保 存</el-button>
		</template>
	</el-dialog>

</template>
<script>
import selectUserDialog from "@/views/module/selectUserDialog";
export default {
	emits: ['success', 'closed'],
	components: {
		selectUserDialog,
	},
	data() {
		return {
			visible: false,
			isSaveing: false,
			isShowMsg:false,
			form: {
				receivablesId:"",
				amount:0,
				payee:'',
				payeeTime: '',
				payeeType: '1',
				remark: '',
			},
			rules: {
				payeeTime: [
					{required: true, message: '收款时间不能为空'}
				],
				payee: [
					{required: true, message: '收款人不能为空',trigger: 'change'}
				],
				amount: [
					{required: true, message: '收款金额不能为空'}
				],
				voucherNo:[
					{required: true, message: '收款凭证不能为空'}
				]
			}
		}
	},
	mounted() {
	},
	methods: {
		open(mode = 'add') {
			this.visible = true;
			return this
		},
		submit() {
			this.$refs.dialogForm.validate(async (valid) => {
				if (valid) {
					this.isSaveing = true;
					let res = await this.$API.finance.contract.insertContractReceivablesRecord.post(this.form);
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
			this.form.receivablesId = data.receivablesId
		},
	}
}
</script>

<style>
.customWidth {
	width: 60%;
}
</style>
