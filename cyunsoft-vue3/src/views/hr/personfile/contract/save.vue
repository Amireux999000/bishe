<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" :disabled="mode=='show'" ref="dialogForm" label-width="100px" label-position="left">
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="关联人员" prop="userId">
						<select-hr-user-dialog v-model:userId="form.userId" :mode="false"/>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="合同编号" prop="contractCode">
						<el-input v-model="form.contractCode" placeholder="合同编号" clearable maxlength="80"></el-input>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="合同类型" prop="contractType">
						<sc-select v-model="form.contractType" :params="{code:'contractType'}" :apiObj="$API.hr.hrDic.getHrDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="签约方式" prop="signType">
						<sc-select v-model="form.signType" :params="{code:'signType'}" :apiObj="$API.hr.hrDic.getHrDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="签约公司" prop="enterprise">
						<el-input v-model="form.enterprise" placeholder="签约公司" maxlength="80" clearable></el-input>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="应聘岗位" prop="workJob">
						<sc-select v-model="form.workJob" :params="{code:'workJob'}" :apiObj="$API.hr.hrDic.getHrDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="是否自动提醒" prop="reminder">
						<el-radio-group v-model="form.reminder">
							<el-radio-button label="0">不提醒</el-radio-button>
							<el-radio-button label="1">自动提醒</el-radio-button>
						</el-radio-group>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="提醒人员" prop="sendToUser" v-if="form.reminder=='1'">
						<select-user-dialog v-model:accountId="form.sendToUser" :mode="true"/>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="合同生效时间" prop="startTime">
						<el-date-picker v-model="form.startTime" placeholder="合同生效时间" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="合同终止时间" prop="endTime">
						<el-date-picker v-model="form.endTime" placeholder="合同终止时间" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="合同期限属性" prop="specialization">
						<sc-select v-model="form.specialization" :params="{code:'specializationType'}" :apiObj="$API.hr.hrDic.getHrDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="合同签订时间" prop="signTime">
						<el-date-picker v-model="form.signTime" placeholder="合同签订时间" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item label="合同备注">
				<el-input v-model="form.remark" placeholder="合同备注" clearable maxlength="380" type="textarea"></el-input>
			</el-form-item>
			<el-form-item label="合同附件" prop="attachId">
				<sc-upload-file :apiObj="apiObj"  v-model="fileList" :data="{module:'hr'}" :showFileList="false" @success="addNewFile">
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
import AttachMenu from '@/views/module/attachMenu'
import SelectHrUserDialog from "@/views/module/selectHrUserDialog.vue";
export default {
	emits: ['success', 'closed'],
	components: {
		SelectHrUserDialog,
		AttachMenu
	},
	data() {
		return {
			visible: false,
			isSaveing: false,
			mode: "add",
			btName: "保存",
			titleMap: {
				add: '创建合同',
				edit: '编辑合同',
				show: '查看'
			},
			fileList:[],
			apiObj:this.$API.file.attach.uploadFile,
			templateList:[],
			templates: [],
			form: {
				contractId:'',
				contractCode: '',
				userId: '',
				contractType: '',
				signType:'',
				enterprise:'',
				workJob:'',
				reminder:'0',
				sendToUser: '',
				startTime: '',
				endTime: '',
				specialization:'',
				signTime:'',
				attachId:'',
				remark:''
			},
			rules: {
				userId: [
					{required: true, message: '关联人不能为空', trigger: 'change'}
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
					this.isSaveing = true;
					var res;
					if (this.mode == "add") {
						res = await this.$API.hr.hrContract.insertHrContract.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.hr.hrContract.updateHrContract.post(this.form);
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
			this.form.contractId = data.contractId
			this.form.contractCode = data.contractCode
			this.form.userId = data.userId
			this.form.contractType = data.contractType
			this.form.signType = data.signType
			this.form.enterprise = data.enterprise
			this.form.workJob = data.workJob
			this.form.reminder = data.reminder
			this.form.sendToUser = data.sendToUser
			this.form.startTime = data.startTime
			this.form.endTime = data.endTime
			this.form.specialization = data.specialization
			this.form.signTime = data.signTime
			this.form.attachId = data.attachId
			this.form.remark = data.remark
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
