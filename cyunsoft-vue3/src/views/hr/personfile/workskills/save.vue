<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" :disabled="mode=='show'" ref="dialogForm" label-width="100px" label-position="left">
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="排序号" prop="sortNo">
						<el-input-number v-model="form.sortNo" placeholder="排序号"></el-input-number>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="技能名称" prop="name">
						<el-input v-model="form.name" placeholder="技能名称" clearable maxlength="80"></el-input>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
			<el-col :lg="12">
				<el-form-item label="关联人员" prop="userId">
					<select-hr-user-dialog v-model:userId="form.userId" :mode="false"/>
				</el-form-item>
			</el-col>
			<el-col :lg="12">
				<el-form-item label="技能等级" prop="skillsLevel">
					<sc-select v-model="form.skillsLevel" :params="{code:'skillsLevel'}" :apiObj="$API.hr.hrDic.getHrDicByCode" clearable filterable style="width: 100%"></sc-select>
				</el-form-item>
			</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="发证机构" prop="notifiedBody">
						<el-input v-model="form.notifiedBody" placeholder="发证机构" maxlength="80" clearable></el-input>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="是否有证书" prop="skillsCerificate">
						<el-radio-group v-model="form.skillsCerificate">
							<el-radio-button label="0">无证书</el-radio-button>
							<el-radio-button label="1">有证书</el-radio-button>
						</el-radio-group>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="发证日期" prop="beginTime">
						<el-date-picker v-model="form.beginTime" placeholder="发证日期" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="终止日期" prop="endTime">
						<el-date-picker v-model="form.endTime" placeholder="终止日期" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item label="技能备注">
				<el-input v-model="form.remark" placeholder="技能备注" clearable maxlength="380" type="textarea"></el-input>
			</el-form-item>
			<el-form-item label="相关附件" prop="attachId">
				<sc-upload-file :apiObj="apiObj" v-model="fileList" :data="{module:'hr'}" :showFileList="false" @success="addNewFile">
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
import selectHrUserDialog from "@/views/module/selectHrUserDialog";
import AttachMenu from '@/views/module/attachMenu'
export default {
	emits: ['success', 'closed'],
	components: {
		selectHrUserDialog,AttachMenu
	},
	data() {
		return {
			visible: false,
			isSaveing: false,
			mode: "add",
			btName: "保存",
			titleMap: {
				add: '添加劳动技能',
				edit: '编辑劳动技能',
				show: '查看'
			},
			fileList: [],
			apiObj: this.$API.file.attach.uploadFile,
			templateList: [],
			templates: [],
			form: {
				recordId: '',
				sortNo: '',
				name: '',
				userId: '',
				skillsLevel: '',
				notifiedBody: '',
				skillsCerificate: "0",
				beginTime: '',
				endTime: '',
				attachId: '',
				remark: ''
			},
			rules: {
				userId: [
					{required: true, message: '关联人不能为空', trigger: 'change'}
				],
				notifiedBody: [
					{required: true, message: '发证机构不能为空'}
				],
				skillsLevel: [
					{required: true, message: '技能等级不能为空'}
				],
				name: [
					{required: true, message: '劳动技能名称不能为空'}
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
						res = await this.$API.hr.hrWorkSkill.insertHrWorkSkills.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.hr.hrWorkSkill.updateHrWorkSkills.post(this.form);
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
			this.form.sortNo = data.sortNo
			this.form.userId = data.userId
			this.form.name = data.name
			this.form.skillsLevel = data.skillsLevel
			this.form.notifiedBody = data.notifiedBody
			this.form.skillsCerificate = data.skillsCerificate
			this.form.beginTime = data.beginTime
			this.form.endTime = data.endTime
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
