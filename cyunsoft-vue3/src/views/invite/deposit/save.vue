<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="关联项目" prop="inviteId">
						<el-select v-model="form.inviteId" clearable filterable remote :remote-method="remoteMethod" style="width: 100%" placeholder="项目名称、编号">
							<el-option v-for="item in options" :key="item.value" :label="item.label" :value="item.value"></el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="投标企业" prop="entId">
						<el-select v-model="form.entId" clearable filterable remote :remote-method="remoteMethod1" style="width: 100%" placeholder="输入公司名称、或统一信用代码、公司编号进行查询选择">
							<el-option v-for="item in options1" :key="item.value" :label="item.label" :value="item.value"></el-option>
						</el-select>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="保证金金额" prop="deposit">
						<el-input v-model="form.deposit" placeholder="备注说明" clearable type="number">
							<template #append>
								元
							</template>
						</el-input>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="收取时间" prop="revTime">
						<el-date-picker v-model="form.revTime" placeholder="收取时间" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="当前状态" prop="status">
						<el-radio-group v-model="form.status">
							<el-radio-button label="0">未退</el-radio-button>
							<el-radio-button label="1">已退</el-radio-button>
						</el-radio-group>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="退回时间" prop="backTime" v-if="form.status=='1'">
						<el-date-picker v-model="form.backTime" placeholder="退回时间" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item label="备注说明">
				<el-input v-model="form.remark" placeholder="备注说明" clearable maxlength="380" type="textarea"></el-input>
			</el-form-item>
		</el-form>
		<template #footer>
			<el-button @click="visible=false">取 消</el-button>
			<el-button v-if="mode!='show'" type="primary" :loading="isSaveing" @click="submit()">保 存</el-button>
		</template>
	</el-dialog>

</template>
<script>
import selectDeptDialog from "@/views/module/selectDeptDialog.vue";
import AttachMenu from "@/views/module/attachMenu.vue";

export default {
	emits: ['success', 'closed'],
	components: {
		AttachMenu,
		selectDeptDialog
	},
	data() {
		return {
			visible: false,
			isSaveing: false,
			mode: "add",
			titleMap: {
				add: '创建保证金记录',
				edit: '编辑保证金记录',
			},
			options:[],
			options1:[],
			fileList: [],
			form: {
				recordId:'',
				inviteId:'',
				entId:'',
				deposit:0,
				revTime:'',
				backTime:'',
				remark:'',
				status: '0',
			},
			rules: {
				inviteId: [
					{required: true, message: '关联招标项目不能为空', trigger: 'blur'}
				],
				entId: [
					{required: true, message: '关联企业不能为空', trigger: 'blur'}
				],
				deposit: [
					{required: true, message: '保证金金额不能为空', trigger: 'blur'}
				],
				revTime: [
					{required: true, message: '收取时间不能为空', trigger: 'blur'}
				],
			}
		}
	},
	mounted() {
		this.remoteMethod("");
		this.remoteMethod1("");
	},
	methods: {
		async remoteMethod(query){
			let res = await this.$API.invite.inviteRecord.getInviteRecordListForSelect.get({keyword:query});
			if (res.code == 200) {
				this.options = res.data
			}
		},
		async remoteMethod1(query){
			let res = await this.$API.invite.inviteEnt.getInviteEntListForSelect.get({keyword:query});
			if (res.code == 200) {
				this.options1 = res.data
			}
		},
		//显示
		open(mode = 'add') {
			this.mode = mode;
			this.visible = true;
			return this
		},
		submit() {
			this.$refs.dialogForm.validate(async (valid) => {
				if (valid) {
					this.isSaveing = true;
					var res;
					if (this.mode == "add") {
						res = await this.$API.invite.inviteDeposit.insertInviteDeposit.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.invite.inviteDeposit.updateInviteDeposit.post(this.form);
					}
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
			this.form.recordId = data.recordId
			this.form.inviteId = data.inviteId
			this.form.entId = data.entId
			this.form.revTime = data.revTime
			this.form.backTime = data.backTime
			this.form.deposit = data.deposit
			this.form.remark = data.remark
			this.form.status = data.status
		},
	}
}
</script>

<style>
.customWidth {
	width: 60%;
}
</style>
