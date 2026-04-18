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
					<el-form-item label="离职类型" prop="leaveType">
						<sc-select v-model="form.leaveType" :params="{code:'leaveType'}" :apiObj="$API.hr.hrDic.getHrDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
			<el-col :lg="12">
				<el-form-item label="离职人员" prop="userId">
					<select-hr-user-dialog v-model:userId="form.userId" :mode="false"/>
				</el-form-item>
			</el-col>
			<el-col :lg="12">
				<el-form-item label="停薪日期" prop="lastSalaryTime">
					<el-date-picker v-model="form.lastSalaryTime" placeholder="停薪日期" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
				</el-form-item>
			</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="申请日期" prop="applyTime">
						<el-date-picker v-model="form.applyTime" placeholder="申请日期" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="计划离职日期" prop="planTime">
						<el-date-picker v-model="form.planTime" placeholder="计划离职日期" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="最终离职日期" prop="factTime">
						<el-date-picker v-model="form.factTime" placeholder="最终离职日期" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="最终结算工资" prop="salary">
						<el-input-number v-model="form.salary" placeholder="最终结算工资"></el-input-number>/元
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item label="离职去向">
				<el-input v-model="form.trace" placeholder="离职去向" clearable maxlength="380" type="textarea"></el-input>
			</el-form-item>
			<el-form-item label="离职手续">
				<el-input v-model="form.leaveCondition" placeholder="离职手续" clearable maxlength="380" type="textarea"></el-input>
			</el-form-item>
			<el-form-item label="离职备注">
				<el-input v-model="form.remark" placeholder="离职备注" clearable maxlength="380" type="textarea"></el-input>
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
				add: '添加人事离职记录',
				edit: '编辑人事离职记录',
				show: '查看'
			},
			fileList: [],
			apiObj: this.$API.file.attach.uploadFile,
			templateList: [],
			templates: [],
			form: {
				recordId: '',
				sortNo: '',
				leaveType: '',
				userId: '',
				lastSalaryTime: '',
				applyTime: '',
				planTime: "",
				factTime: '',
				salary: '',
				trace:'',
				leaveCondition:'',
				attachId: '',
				remark: ''
			},
			rules: {
				userId: [
					{required: true, message: '关联人不能为空', trigger: 'change'}
				],
				trace: [
					{required: true, message: '离职去向不能为空'}
				],
				leaveType: [
					{required: true, message: '离职类型不能为空'}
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
						res = await this.$API.hr.hrLeave.insertHrLeaveRecord.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.hr.hrLeave.updateHrLeaveRecord.post(this.form);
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
			this.form.leaveType = data.leaveType
			this.form.lastSalaryTime = data.lastSalaryTime
			this.form.applyTime = data.applyTime
			this.form.planTime = data.planTime
			this.form.factTime = data.factTime
			this.form.salary = data.salary
			this.form.trace = data.trace
			this.form.leaveCondition = data.leaveCondition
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
