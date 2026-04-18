<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-row :gutter="24">
				<el-col :lg="24">
					<el-form-item label="巡检标题" prop="title">
						<el-input v-model="form.title" placeholder="巡检标题" maxlength="40" clearable></el-input>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="库房编号" prop="roomId">
						<el-select v-model="form.roomId" clearable filterable remote :remote-method="remoteMethod" style="width: 100%" placeholder="输入库房编号或地址查询">
							<el-option v-for="item in options" :key="item.value" :label="item.label" :value="item.value"></el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="巡检类型" prop="patrolType">
						<sc-select v-model="form.patrolType" :params="{code:'patrolType'}" :apiObj="$API.archives.archivesDic.getArchivesDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="巡检人员" prop="patrolUser">
						<select-user-dialog v-model:accountId="form.patrolUser" :mode="false"/>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="巡检时间" prop="patrolTime">
						<el-date-picker v-model="form.patrolTime" placeholder="巡检时间" type="datetime" value-format="YYYY-MM-DD HH:mm" style="width: 100%;"></el-date-picker>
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
				add: '巡检登记',
				edit: '巡检登记',
			},
			fileList:[],
			form: {
				recordId:'',
				roomId: '',
				title: '',
				patrolType: '',
				patrolUser:'',
				patrolTime:'',
				remark: ''
			},
			rules: {
				roomId: [
					{required: true, message: '库房编号不能为空', trigger: 'blur'}
				],
				patrolType:[
					{required: true, message: '巡检类型不能为空', trigger: 'blur'}
				],
				patrolTime:[
					{required: true, message: '巡检时间不能为空', trigger: 'blur'}
				],
				patrolUser:[
					{required: true, message: '巡检人不能为空', trigger: 'blur'}
				]
			}
		}
	},
	mounted() {
		this.remoteMethod("")
	},
	methods: {
		async remoteMethod(query){
			let res = await this.$API.archives.archivesRoom.getArchivesRoomListForSelect.get({keyword:query});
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
						res = await this.$API.archives.archivesPatrol.insertArchivesPatrol.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.archives.archivesPatrol.updateArchivesPatrol.post(this.form);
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
			this.form.roomId = data.roomId
			this.form.title = data.title
			this.form.patrolType = data.patrolType
			this.form.patrolUser =data.patrolUser
			this.form.patrolTime = data.patrolTime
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
