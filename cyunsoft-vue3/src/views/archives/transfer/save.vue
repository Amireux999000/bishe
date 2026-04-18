<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="转移标题" prop="title">
				<el-input v-model="form.title" placeholder="转移标题" maxlength="100" clearable></el-input>
			</el-form-item>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="档案编号" prop="archivesId">
						<el-select v-model="form.archivesId" clearable filterable remote :remote-method="remoteArchivesMethod" style="width: 100%" placeholder="输入档案编号">
							<el-option v-for="item in options1" :key="item.value" :label="item.label" :value="item.value"></el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="转移人员" prop="transferUser">
						<select-user-dialog v-model:accountId="form.transferUser" :mode="false"/>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="转移类型" prop="transferType">
						<sc-select v-model="form.transferType" :params="{code:'transferType'}" :apiObj="$API.archives.archivesDic.getArchivesDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="转移时间" prop="transferTime">
						<el-date-picker v-model="form.transferTime" placeholder="转移时间" type="datetime" value-format="YYYY-MM-DD HH:mm" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item label="转换事由" prop="reason">
				<el-input type="textarea" v-model="form.reason" placeholder="转换事由" maxlength="380" clearable></el-input>
			</el-form-item>
			<el-form-item label="备注说明" prop="remark">
				<el-input type="textarea" v-model="form.remark" placeholder="备注说明" maxlength="380" clearable></el-input>
			</el-form-item>
		</el-form>
		<template #footer>
			<el-button @click="visible=false">取 消</el-button>
			<el-button v-if="mode!='show'" type="primary" :loading="isSaveing" @click="submit()">确 认</el-button>
		</template>
	</el-dialog>

</template>
<script>
import selectUserDialog from "@/views/module/selectUserDialog.vue";
export default {
	emits: ['success', 'closed'],
	components: {
		selectUserDialog,
	},
	data() {
		return {
			visible: false,
			isSaveing: false,
			mode: "add",
			titleMap: {
				add: '档案转移登记',
				edit: '档案转移登记',
			},
			options1: [],
			form: {
				recordId:'',
				title:'',
				archivesId:'',
				transferTime:'',
				transferUser:'',
				transferType: '',
				reason:'',
				remark:'',
			},
			rules: {
				title: [
					{required: true, message: '转移标题不能为空', trigger: 'blur'}
				],
				archivesId: [
					{required: true, message: '档案编号不能为空', trigger: 'blur'}
				],
				transferType:[
					{required: true, message: '转移类型不能为空', trigger: 'blur'}
				],
				transferUser:[
					{required: true, message: '转移人员不能为空', trigger: 'change'}
				],
				transferTime:[
					{required: true, message: '转移时间不能为空', trigger: 'blur'}
				]
			}
		}
	},
	mounted() {
		this.remoteArchivesMethod("")
	},
	methods: {
		async remoteArchivesMethod(query){
			let res = await this.$API.archives.archivesRecord.getArchivesRecordListForSelect.get({keyword:query});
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
						res = await this.$API.archives.archivesTransfer.insertArchivesTransfer.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.archives.archivesTransfer.updateArchivesTransfer.post(this.form);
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
			this.form.archivesId = data.archivesId
			this.form.transferTime = data.transferTime
			this.form.transferUser =data.transferUser
			this.form.transferType = data.transferType
			this.form.reason = data.reason
			this.form.remark = data.remark
		},
	}
}
</script>

<style>
.customWidth {
	width: 60%;
}
</style>
