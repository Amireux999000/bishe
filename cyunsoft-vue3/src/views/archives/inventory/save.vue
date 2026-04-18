<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-row :gutter="24">
				<el-col :lg="24">
					<el-form-item label="盘点标题" prop="title">
						<el-input v-model="form.title" placeholder="盘点标题" maxlength="40" clearable></el-input>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="档案架号" prop="frameId">
						<el-select v-model="form.frameId" clearable filterable remote :remote-method="remoteMethod" style="width: 100%" placeholder="输入档案架编号或库房编号查询">
							<el-option v-for="item in options" :key="item.value" :label="item.label" :value="item.value"></el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="盘点类型" prop="inventoryType">
						<sc-select v-model="form.inventoryType" :params="{code:'inventoryType'}" :apiObj="$API.archives.archivesDic.getArchivesDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="盘点人员" prop="inventoryUser">
						<select-user-dialog v-model:accountId="form.inventoryUser" :mode="false"/>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="盘点时间" prop="inventoryTime">
						<el-date-picker v-model="form.inventoryTime" placeholder="盘点时间" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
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
				add: '录入档案盘点',
				edit: '编辑档案盘点',
			},
			fileList:[],
			options:[],
			form: {
				recordId:'',
				frameId: '',
				title: '',
				inventoryType: '',
				inventoryUser:'',
				inventoryTime:'',
				remark: ''
			},
			rules: {
				title:[
					{required: true, message: '盘点标题不能为空', trigger: 'blur'}
				],
				frameId: [
					{required: true, message: '档案架编号不能为空', trigger: 'blur'}
				],
				inventoryType:[
					{required: true, message: '盘点类型不能为空', trigger: 'blur'}
				],
				inventoryTime:[
					{required: true, message: '盘点时间不能为空', trigger: 'blur'}
				],
				inventoryUser:[
					{required: true, message: '盘点人员不能为空', trigger: 'blur'}
				]
			}
		}
	},
	mounted() {
		this.remoteMethod("")
	},
	methods: {
		async remoteMethod(query){
			let res = await this.$API.archives.archivesFrame.getArchivesFrameListForSelect.get({keyword:query});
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
					var res;
					if (this.mode == "add") {
						res = await this.$API.archives.archivesInventory.insertArchivesInventory.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.archives.archivesInventory.updateArchivesInventory.post(this.form);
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
			this.form.frameId = data.frameId
			this.form.title = data.title
			this.form.inventoryType = data.inventoryType
			this.form.inventoryUser =data.inventoryUser
			this.form.inventoryTime = data.inventoryTime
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
