<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="销毁标题" prop="title">
						<el-input v-model="form.title" placeholder="销毁标题" maxlength="100" clearable></el-input>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="销毁类型" prop="destroyType">
						<sc-select v-model="form.destroyType" :params="{code:'destroyType'}" :apiObj="$API.archives.archivesDic.getArchivesDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="档案编号" prop="archivesId">
						<el-select v-model="form.archivesId" clearable filterable remote :remote-method="remoteMethod" style="width: 100%" placeholder="输入库房编号或地址查询">
							<el-option v-for="item in options" :key="item.value" :label="item.label" :value="item.value"></el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="销毁时间" prop="destroyTime">
						<el-date-picker v-model="form.destroyTime" placeholder="销毁时间" type="datetime" value-format="YYYY-MM-DD HH:mm" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="销毁人" prop="destroyUser">
						<select-user-dialog v-model:accountId="form.destroyUser" :mode="false"/>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="见证人" prop="witnessUser">
						<select-user-dialog v-model:accountId="form.witnessUser" :mode="false"/>
					</el-form-item>
				</el-col>
			</el-row>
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
				add: '档案销毁登记',
				edit: '档案销毁登记',
			},
			fileList:[],
			options:[],
			form: {
				recordId:'',
				archivesId: '',
				destroyType: '',
				destroyUser: '',
				witnessUser: '',
				destroyTime:'',
				remark:'',
			},
			rules: {
				title: [
					{required: true, message: '销毁标题不能为空', trigger: 'blur'}
				],
				archivesId: [
					{required: true, message: '档案编号不能为空', trigger: 'blur'}
				],
				destroyType:[
					{required: true, message: '销毁类型不能为空', trigger: 'blur'}
				],
				destroyUser:[
					{required: true, message: '销毁人不能为空', trigger: 'change'}
				],
				witnessUser:[
					{required: true, message: '见证人不能为空', trigger: 'blur'}
				],
				destroyTime:[
					{required: true, message: '销毁时间不能为空', trigger: 'blur'}
				]
			}
		}
	},
	mounted() {
		this.remoteMethod("")
	},
	methods: {
		async remoteMethod(query){
			let res = await this.$API.archives.archivesRecord.getArchivesRecordListForSelect.get({keyword:query});
			if (res.code == 200) {
				this.options = res.data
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
					if(this.form.destroyUser==this.form.witnessUser)
					{
						this.$alert("销毁人与见证人不能为同一人！", "提示", {type: 'error'});
						this.isSaveing = false;
						return;
					}
					var res;
					if (this.mode == "add") {
						res = await this.$API.archives.archivesDestroy.insertArchivesDestroy.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.archives.archivesDestroy.updateArchivesDestroy.post(this.form);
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
			this.form.archivesId = data.archivesId
			this.form.destroyType = data.destroyType
			this.form.destroyUser = data.destroyUser
			this.form.destroyTime =data.destroyTime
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
