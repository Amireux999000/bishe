<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="标书文件" prop="fileId">
						<el-select v-model="form.fileId" clearable filterable remote :remote-method="remoteMethod" style="width: 100%" placeholder="项目名称、编号">
							<el-option v-for="item in options" :key="item.value" :label="item.label" :value="item.value"></el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="购买企业" prop="entId">
						<el-select v-model="form.entId" clearable filterable remote :remote-method="remoteMethod1" style="width: 100%" placeholder="输入公司名称、或统一信用代码、公司编号进行查询选择">
							<el-option v-for="item in options1" :key="item.value" :label="item.label" :value="item.value"></el-option>
						</el-select>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="出售数量" prop="quantity">
						<el-input v-model="form.quantity" placeholder="出售数量" clearable type="number">
							<template #append>
								份
							</template>
						</el-input>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="出售时间" prop="sellTime">
						<el-date-picker v-model="form.sellTime" placeholder="出售时间" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="出售价格" prop="amount">
						<el-input v-model="form.amount" placeholder="出售价格" clearable type="number">
							<template #append>
								元
							</template>
						</el-input>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="电子邮件" prop="receiveEmail">
						<el-input v-model="form.receiveEmail" placeholder="电子邮件" clearable></el-input>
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
export default {
	emits: ['success', 'closed'],
	components: {
	},
	data() {
		return {
			visible: false,
			isSaveing: false,
			mode: "add",
			titleMap: {
				add: '创建标书出售记录',
				edit: '编辑标书出售记录',
			},
			options:[],
			options1:[],
			apiObj: this.$API.file.attach.uploadFile,
			fileList: [],
			form: {
				recordId:'',
				fileId:'',
				entId:'',
				sellTime:'',
				remark:'',
				quantity: 1,
				amount:0,
				receiveEmail:'',
			},
			rules: {
				fileId: [
					{required: true, message: '标书文件不能为空', trigger: 'blur'}
				],
				entId: [
					{required: true, message: '购买企业不能为空', trigger: 'blur'}
				],
				quantity:[
					{required: true, message: '出售数量不能为空', trigger: 'blur'}
				],
				sellTime:[
					{required: true, message: '出购时间不能为空', trigger: 'blur'}
				],
				amount:[
					{required: true, message: '出购价格不能为空', trigger: 'blur'}
				]
			}
		}
	},
	mounted() {
		this.remoteMethod("");
		this.remoteMethod1("");
	},
	methods: {
		async remoteMethod(query){
			let res = await this.$API.invite.inviteFile.getInviteFileListForSelect.get({keyword:query});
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
						res = await this.$API.invite.inviteFileSell.insertInviteFileSell.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.invite.inviteFileSell.updateInviteFileSell.post(this.form);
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
			this.form.fileId = data.fileId
			this.form.entId = data.entId
			this.form.sellTime = data.sellTime
			this.form.remark = data.remark
			this.form.quantity = data.quantity
			this.form.amount = data.amount
			this.form.receiveEmail = data.receiveEmail
		},
		addNewFile(res, file)
		{
			let tArr =[];
			if(this.form.attachId!=undefined&&this.form.attachId!=null&&this.form.attachId!=''){
				tArr = this.form.attachId.split(",");
			}
			tArr.push(res.data.attachId);
			this.form.attachId = tArr.join(",");
		}
	}
}
</script>

<style>
.customWidth {
	width: 60%;
}
</style>
