<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-row :gutter="24">
				<el-col :lg="24">
					<el-form-item label="移库标题" prop="title">
						<el-input v-model="form.title" placeholder="移库标题" maxlength="40" clearable></el-input>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="档案编号" prop="archivesId">
						<el-select v-model="form.archivesId" clearable filterable remote :remote-method="remoteArchivesMethod" style="width: 100%" placeholder="输入档案编号">
							<el-option v-for="item in options1" :key="item.value" :label="item.label" :value="item.value"></el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="移库类型" prop="moveType">
						<sc-select v-model="form.moveType" :params="{code:'moveType'}" :apiObj="$API.archives.archivesDic.getArchivesDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="原库房" prop="sourceRoomId">
						<el-select v-model="form.sourceRoomId" clearable filterable remote :remote-method="remoteRoomMethod1" style="width: 100%" placeholder="输入档案编号">
							<el-option v-for="item in options2" :key="item.value" :label="item.label" :value="item.value"></el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="目标库房" prop="targetRoomId">
						<el-select v-model="form.targetRoomId" clearable filterable remote :remote-method="remoteRoomMethod2" style="width: 100%" placeholder="输入档案编号">
							<el-option v-for="item in options3" :key="item.value" :label="item.label" :value="item.value"></el-option>
						</el-select>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="移库人员" prop="moveUser">
						<select-user-dialog v-model:accountId="form.moveUser" :mode="false"/>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="移库时间" prop="moveTime">
						<el-date-picker v-model="form.moveTime" placeholder="移库时间" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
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
				add: '档案移库',
				edit: '档案移库',
			},
			fileList:[],
			options1: [],
			options2: [],
			options3: [],
			form: {
				recordId:'',
				title: '',
				archivesId: '',
				sourceRoomId:'',
				targetRoomId:'',
				moveType: '',
				moveUser:'',
				moveTime:'',
				remark: ''
			},
			rules: {
				title:[
					{required: true, message: '盘点标题不能为空', trigger: 'blur'}
				],
				archivesId: [
					{required: true, message: '档案编号不能为空', trigger: 'blur'}
				],
				sourceRoomId: [
					{required: true, message: '原库房不能为空', trigger: 'blur'}
				],
				targetRoomId: [
					{required: true, message: '目标库房不能为空', trigger: 'blur'}
				],
				moveType:[
					{required: true, message: '移库类型不能为空', trigger: 'blur'}
				],
				moveTime:[
					{required: true, message: '移库时间不能为空', trigger: 'blur'}
				],
				moveUser:[
					{required: true, message: '移库人员不能为空', trigger: 'blur'}
				]
			}
		}
	},
	mounted() {
		this.remoteArchivesMethod("");
		this.remoteRoomMethod1("");
		this.remoteRoomMethod2("");
	},
	methods: {
		async remoteRoomMethod1(query){
			let res = await this.$API.archives.archivesRoom.getArchivesRoomListForSelect.get({keyword:query});
			if (res.code == 200) {
				this.options2 = res.data
			}
		},
		async remoteRoomMethod2(query){
			let res = await this.$API.archives.archivesRoom.getArchivesRoomListForSelect.get({keyword:query});
			if (res.code == 200) {
				this.options3 = res.data
			}
		},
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
						res = await this.$API.archives.archivesMove.insertArchivesMove.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.archives.archivesMove.updateArchivesMove.post(this.form);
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
			this.form.title = data.title
			this.form.sourceRoomId = data.sourceRoomId
			this.form.targetRoomId = data.targetRoomId
			this.form.moveType = data.moveType
			this.form.moveUser =data.moveUser
			this.form.moveTime = data.moveTime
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
