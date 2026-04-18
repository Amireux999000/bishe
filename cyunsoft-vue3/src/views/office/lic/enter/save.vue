<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" :disabled="mode=='show'" ref="dialogForm" label-width="100px" label-position="left">
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="证照名称" prop="title">
						<el-input v-model="form.title" placeholder="证照名称" clearable maxlength="80"></el-input>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="证照类型" prop="licType">
						<sc-select v-model="form.licType" :apiObj="$API.office.licenceType.getLicenceTypeList" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
			<el-col :lg="12">
				<el-form-item label="证照编号" prop="licCode">
					<el-input v-model="form.licCode" placeholder="证照编号" clearable maxlength="80"></el-input>
				</el-form-item>
			</el-col>
				<el-col :lg="12">
					<el-form-item label="发证机构" prop="authority">
						<el-input v-model="form.authority" placeholder="发证机构" maxlength="80" clearable></el-input>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="是否自动提醒" prop="smsFlag">
						<el-radio-group v-model="form.smsFlag">
							<el-radio-button label="0">不提醒</el-radio-button>
							<el-radio-button label="1">自动提醒</el-radio-button>
						</el-radio-group>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="提醒人员" prop="reminder" v-if="form.smsFlag=='1'">
						<select-user-dialog v-model:accountId="form.reminder" :mode="true"/>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="生效日期" prop="beginTime">
						<el-date-picker v-model="form.beginTime" placeholder="生效日期" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="截止日期" prop="endTime">
						<el-date-picker v-model="form.endTime" placeholder="截止日期" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item label="证照备注">
				<el-input v-model="form.remark" placeholder="证照备注" clearable maxlength="380" type="textarea"></el-input>
			</el-form-item>
			<el-form-item label="证照附件" prop="attachId">
				<sc-upload-file :apiObj="apiObj" v-model="fileList" :data="{module:'licence'}" :showFileList="false" @success="addNewFile">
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
import AttachMenu from '@/views/module/attachMenu'
export default {
	emits: ['success', 'closed'],
	components: {
		selectUserDialog,
		AttachMenu
	},
	data() {
		return {
			visible: false,
			isSaveing: false,
			mode: "add",
			btName: "保存",
			titleMap: {
				add: '添加证照信息',
				edit: '编辑证照信息',
				show: '查看'
			},
			fileList: [],
			apiObj: this.$API.file.attach.uploadFile,
			form: {
				recordId: '',
				title: '',
				licCode: '',
				authority: '',
				licType: "",
				smsFlag:"0",
				reminder: '',
				sendToUser: '',
				beginTime: '',
				endTime: '',
				attachId: '',
				remark: '',
				status:'0'
			},
			rules: {
				authority: [
					{required: true, message: '发证机构不能为空'}
				],
				licCode: [
					{required: true, message: '证照编号不能为空'}
				],
				title: [
					{required: true, message: '证照名称不能为空'}
				],
				licType: [
					{required: true, message: '证照类型不能为空'}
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
						res = await this.$API.office.licenceRecord.insertLicenceRecord.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.office.licenceRecord.updateLicenceRecord.post(this.form);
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
			this.form.title = data.title
			this.form.licCode = data.licCode
			this.form.authority = data.authority
			this.form.licType = data.licType
			this.form.smsFlag = data.smsFlag
			this.form.reminder = data.reminder
			this.form.beginTime = data.beginTime
			this.form.endTime = data.endTime
			this.form.attachId = data.attachId
			this.form.remark = data.remark
			this.form.status = data.status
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
