<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" :width="500" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="120px" label-position="left">
			<el-form-item label="卷库名称" prop="title">
				<el-input v-model="form.title" placeholder="卷库名称" maxlength="40" clearable></el-input>
			</el-form-item>
			<el-form-item label="排序号" prop="sortNo">
				<el-input-number v-model="form.sortNo" controls-position="right" :min="1" style="width: 100%;"></el-input-number>
			</el-form-item>
			<el-form-item label="卷库编号" prop="codeNo">
				<el-input v-model="form.codeNo" placeholder="卷库编号" maxlength="40" clearable></el-input>
			</el-form-item>
			<el-form-item label="存放档案架" prop="frameId">
				<el-select v-model="form.frameId" clearable filterable remote :remote-method="remoteMethod" style="width: 100%" placeholder="输入档案架编号查询">
					<el-option v-for="item in options" :key="item.value" :label="item.label" :value="item.value"></el-option>
				</el-select>
			</el-form-item>
			<el-form-item label="保存周期(起)" prop="beginTime">
				<el-date-picker style="width: 100%"
								v-model="form.beginTime"
								type="datet"
								value-format="YYYY-MM-DD">
				</el-date-picker>
			</el-form-item>
			<el-form-item label="保存周期(止)" prop="endTime">
				<el-date-picker style="width: 100%"
								v-model="form.endTime"
								type="date"
								value-format="YYYY-MM-DD">
				</el-date-picker>
			</el-form-item>
			<el-form-item label="保存年限(年)" prop="storagePeriod">
				<el-input-number v-model="form.storagePeriod" controls-position="right" :min="1" style="width: 100%;"></el-input-number>
			</el-form-item>
			<el-form-item label="涉密等级" prop="classifiedLevel">
				<sc-select v-model="form.classifiedLevel" :params="{code:'archivesSmLevel'}" :apiObj="$API.archives.archivesDic.getArchivesDicByCode" clearable filterable style="width: 100%"></sc-select>
			</el-form-item>
			<el-form-item label="档案编号(起)" prop="beginNum">
				<el-input-number v-model="form.beginNum" controls-position="right" :min="1" style="width: 100%;"></el-input-number>
			</el-form-item>
			<el-form-item label="档案编号(止)" prop="endNum">
				<el-input-number v-model="form.endNum" controls-position="right" :min="1" style="width: 100%;"></el-input-number>
			</el-form-item>
			<el-form-item label="当前编号" prop="currentNum">
				<el-input-number v-model="form.currentNum" controls-position="right" :min="1" style="width: 100%;"></el-input-number>
			</el-form-item>
			<el-form-item label="管理员" prop="manager">
				<select-user-dialog v-model:accountId="form.manager" :mode="true"/>
			</el-form-item>
			<el-form-item label="当前状态" prop="status">
				<el-switch v-model="form.status" active-value="1" inactive-value="0"></el-switch>
			</el-form-item>
			<el-form-item label="备注">
				<el-input type="textarea" :rows="2" maxlength="280" placeholder="备注" v-model="form.remark"></el-input>
			</el-form-item>
		</el-form>
		<template #footer>
			<el-button @click="visible=false">取 消</el-button>
			<el-button v-if="mode!='show'" type="primary" :loading="isSaveing" @click="submit()">保 存</el-button>
		</template>
	</el-dialog>

</template>
<script>
import selectUserDialog from "@/views/module/selectUserDialog.vue";

export default {
	emits: ['success', 'closed'],
	components: {
		selectUserDialog
	},
	data() {
		return {
			visible: false,
			isSaveing: false,
			mode: "add",
			titleMap: {
				add: '创建卷库',
				edit: '编辑卷库',
			},
			form: {
				recordId:'',
				sortNo: 0,
				title: '',
				codeNo:'',
				codeRule:'',
				frameId:'',
				beginTime:'',
				endTime:'',
				beginNum:0,
				endNum:0,
				currentNum:0,
				classifiedLevel:'',
				storagePeriod:1,
				manager:'',
				status:'',
				remark:''
			},
			options: [],
			rules: {
				title:[
					{required: true, message: '卷库标题不能为空', trigger: 'blur'}
				],
				codeNo: [
					{required: true, message: '卷库编号不能为空', trigger: 'blur'}
				],
				frameId: [
					{required: true, message: '存放档案架不能为空', trigger: 'blur'}
				],
				storagePeriod: [
					{required: true, message: '保存年限不能为空', trigger: 'blur'}
				],
				beginNum: [
					{required: true, message: '档案编号(起)不能为空', trigger: 'blur'}
				],
				endNum: [
					{required: true, message: '档案编号(止)不能为空', trigger: 'blur'}
				],
				currentNum:[
					{required: true, message: '当前编号不能为空', trigger: 'blur'}
				]
			}
		}
	},
	mounted() {
		this.remoteMethod("");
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
						res = await this.$API.archives.archivesLibrary.insertArchivesLibrary.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.archives.archivesLibrary.updateArchivesLibrary.post(this.form);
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
			this.form.title = data.title
			this.form.codeNo = data.codeNo
			this.form.codeRule = data.codeRule
			this.form.frameId = data.frameId
			this.form.beginTime = data.beginTime
			this.form.endTime = data.endTime
			this.form.beginNum = data.beginNum
			this.form.endNum = data.endNum
			this.form.currentNum = data.currentNum
			this.form.classifiedLevel = data.classifiedLevel
			this.form.storagePeriod = data.storagePeriod
			this.form.manager = data.manager
			this.form.status = data.status
			this.form.remark = data.remark
		},
	}
}
</script>

