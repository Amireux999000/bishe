<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="关联合同" prop="contractJson">
						<sc-table-select v-model="form.contractJson" :apiObj="apiObjContract" :table-width="400" clearable collapse-tags collapse-tags-tooltip :props="props">
							<template #header="{form, submit}">
								<el-form :inline="true" :model="form">
									<el-form-item>
										<el-input v-model="form.keyword" placeholder="合同名称 / 编号" maxlength="80" clearable></el-input>
									</el-form-item>
									<el-form-item>
										<el-button type="primary" @click="submit">查询</el-button>
									</el-form-item>
								</el-form>
							</template>
							<el-table-column prop="contractCode" label="合同编号" width="100"></el-table-column>
							<el-table-column prop="title" label="合同名称"></el-table-column>
						</sc-table-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="发票类型" prop="billType">
						<sc-select v-model="form.billType" :params="{code:'billType'}" :apiObj="$API.system.sysDic.getSysDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="票据编号" prop="billCode">
						<el-input v-model="form.billCode" placeholder="票据编号" clearable maxlength="40"></el-input>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="票据事件" prop="isOpen">
						<el-radio-group v-model="form.isOpen">
							<el-radio-button label="1">开票</el-radio-button>
							<el-radio-button label="2">收票</el-radio-button>
						</el-radio-group>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="开票日期" prop="billTime">
						<el-date-picker v-model="form.billTime" placeholder="开票日期" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="开票金额" prop="total">
						<el-input-number v-model="form.total" placeholder="开票金额" clearable></el-input-number>/元
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item label="开票备注">
				<el-input v-model="form.remark" placeholder="开票备注" maxlength="380" clearable type="textarea"></el-input>
			</el-form-item>
			<el-form-item label="相关附件" prop="attachId">
				<sc-upload-file :apiObj="apiObj"  v-model="fileList" :data="{module:'contract'}" :showFileList="false" @success="addNewFile">
					<el-button type="primary" icon="el-icon-upload">上传附件</el-button>
				</sc-upload-file>
				<attach-menu v-model:attachIds="form.attachId" :roleFlag="4" :preview="true"></attach-menu>
			</el-form-item>
		</el-form>
		<template #footer>
			<el-button @click="visible=false">取 消</el-button>
			<el-button v-if="mode!='show'" type="primary" :loading="isSaveing" @click="submit()">保 存</el-button>
		</template>
	</el-dialog>

</template>
<script>
import selectUserDialog from "@/views/module/selectUserDialog";
import AttachMenu from "@/views/module/attachMenu";
export default {
	emits: ['success', 'closed'],
	components: {
		selectUserDialog,
		AttachMenu
	},
	data() {
		return {
			props: {
				label: 'title',
				value: 'contractId',
				keyword: "keyword"
			},
			apiObjContract:this.$API.finance.contract.getContractForSelect,
			apiObj:this.$API.file.attach.uploadFile,
			visible: false,
			isSaveing: false,
			isShowMsg:false,
			fileList:[],
			mode: "add",
			titleMap: {
				add: '录入开票记录',
				edit: '编辑开票记录',
			},
			templates: [],
			form: {
				billId:"",
				contractId:"",
				customerName:'',
				billCode:'',
				billType:'',
				isOpen: '1',
				billTime: '',
				total: 0,
				remark: '',
				attachId: ''
			},
			rules: {
				contractJson: [
					{required: true, message: '关联合同不能为空', trigger: 'change'}
				],
				accountId:[
					{required: true, message: '负责人不能为空', trigger: 'change'}
				],
				payabledTime:[
					{required: true, message: '应付日期不能为空'}
				],
				unPayabled:[
					{required: true, message: '应付金额不能为空'}
				]
			}
		}
	},
	mounted() {
	},
	methods: {
		//显示
		open(mode = 'add') {
			this.mode = mode;
			this.visible = true;
			return this
		},
		submit() {
			this.$refs.dialogForm.validate(async (valid) => {
				if (valid) {
					this.form.contractId = this.form.contractJson.contractId;
					this.form.contractJson = JSON.stringify(this.form.contractJson);
					this.isSaveing = true;
					var res;
					if (this.mode == "add") {
						res = await this.$API.finance.contract.insertContractBill.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.finance.contract.updateContractBill.post(this.form);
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
			this.form.billId = data.billId
			this.form.contractId = data.contractId
			if(data.contractJson)
			{
				this.form.contractJson = JSON.parse(data.contractJson)
			}
			this.form.customerName = data.customerName
			this.form.billCode = data.billCode
			this.form.billType = data.billType
			this.form.isOpen = data.isOpen
			this.form.billTime = data.billTime
			this.form.total = data.total
			this.form.remark = data.remark
			this.form.attachId = data.attachId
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
