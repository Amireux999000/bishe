<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" :disabled="mode=='show'" ref="dialogForm" label-width="150px" label-position="left">
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="排序号" prop="sortNo">
						<el-input-number v-model="form.sortNo" placeholder="排序号"></el-input-number>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="文件标题" prop="title">
						<el-input v-model="form.title" placeholder="文件标题" clearable maxlength="80"></el-input>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
			<el-col :lg="12">
				<el-form-item label="调动人员" prop="userId">
					<select-hr-user-dialog v-model:userId="form.userId" :mode="false"/>
				</el-form-item>
			</el-col>
			<el-col :lg="12">
				<el-form-item label="调动类型" prop="transferType">
					<sc-select v-model="form.transferType" :params="{code:'transferType'}" :apiObj="$API.hr.hrDic.getHrDicByCode" clearable filterable style="width: 100%"></sc-select>
				</el-form-item>
			</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="调动日期" prop="transferTime">
						<el-date-picker v-model="form.transferTime" placeholder="调动日期" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="生效日期" prop="startTime">
						<el-date-picker v-model="form.startTime" placeholder="生效日期" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="调动前单位名称" prop="compName">
						<el-input v-model="form.compName" placeholder="调动前单位名称" maxlength="80" clearable></el-input>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="调动后单位名称" prop="transferComp">
						<el-input v-model="form.transferComp" placeholder="调动后单位名称" maxlength="80" clearable></el-input>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="调动前部门名称" prop="deptName">
						<el-input v-model="form.deptName" placeholder="调动前部门名称" maxlength="80" clearable></el-input>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="调动后部门名称" prop="transferDept">
						<el-input v-model="form.transferDept" placeholder="调动后部门名称" maxlength="80" clearable></el-input>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="调动前职务名称" prop="levelName">
						<el-input v-model="form.levelName" placeholder="调动前职务名称" maxlength="80" clearable></el-input>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="调动后职务名称" prop="transferLevel">
						<el-input v-model="form.transferLevel" placeholder="调动后职务名称" maxlength="80" clearable></el-input>
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item label="调动手续办理" prop="transferCondition">
				<el-input v-model="form.transferCondition" placeholder="调动手续办理" clearable maxlength="380" type="textarea"></el-input>
			</el-form-item>
			<el-form-item label="备注说明">
				<el-input v-model="form.remark" placeholder="备注说明" clearable maxlength="380" type="textarea"></el-input>
			</el-form-item>
			<el-form-item label="相关附件" prop="attachId">
				<sc-upload-file :apiObj="apiObj" v-model="fileList" :data="{module:'hr'}"  :showFileList="false" @success="addNewFile">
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
				add: '添加人事调动记录',
				edit: '编辑人事调动记录',
				show: '查看'
			},
			fileList: [],
			apiObj: this.$API.file.attach.uploadFile,
			templateList: [],
			templates: [],
			form: {
				transferId: '',
				sortNo: '',
				title: '',
				userId: '',
				transferType: '',
				transferTime: '',
				startTime: "",
				compName: '',
				transferComp: '',
				deptName: '',
				transferDept: '',
				levelName: '',
				transferLevel: '',
				transferCondition: '',
				attachId: '',
				remark: ''
			},
			rules: {
				userId: [
					{required: true, message: '关联人不能为空', trigger: 'change'}
				],
				title:[
					{required: true, message: '文件标题不能为空', trigger: 'change'}
				],
				transferType:[
					{required: true, message: '调动类型不能为空', trigger: 'change'}
				],
				transferTime:[
					{required: true, message: '调动日期不能为空', trigger: 'change'}
				],
				startTime:[
					{required: true, message: '生效日期不能为空', trigger: 'change'}
				],
				transferComp: [
					{required: true, message: '调动后单位名称不能为空'}
				],
				compName: [
					{required: true, message: '调动前单位名称不能为空'}
				],
				transferCondition: [
					{required: true, message: '调动手续办理不能为空'}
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
						res = await this.$API.hr.hrTransfer.insertHrPersonnelTransfer.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.hr.hrTransfer.updateHrPersonnelTransfer.post(this.form);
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
			this.form.transferId = data.transferId
			this.form.sortNo = data.sortNo
			this.form.userId = data.userId
			this.form.title = data.title
			this.form.transferType = data.transferType
			this.form.transferTime = data.transferTime
			this.form.startTime = data.startTime
			this.form.compName = data.compName
			this.form.transferComp = data.transferComp
			this.form.deptName = data.deptName
			this.form.transferDept = data.transferDept
			this.form.levelName = data.levelName
			this.form.transferLevel = data.transferLevel
			this.form.transferCondition = data.transferCondition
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
