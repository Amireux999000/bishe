<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="事件标题" prop="title">
				<el-input v-model="form.title" placeholder="事件标题" clearable maxlength="80"></el-input>
			</el-form-item>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="事件类型" prop="type">
						<sc-select v-model="form.eventType" :apiObj="$API.supervision.supervisionConfig.getSupervisionConfigForSelect" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="事件等级" prop="levelId">
						<sc-select v-model="form.levelId" :params="{code:'supervisionLevel'}" :apiObj="$API.system.sysDic.getSysDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="督查领导" prop="leadId">
						<el-select v-model="form.leadId" style="width: 100%">
							<el-option v-for="item in userList" :key="item.accountId" :value="item.accountId" :label="item.userName"></el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="牵头人" prop="handedUser">
						<select-user-dialog v-model:accountId="form.handedUser" :mode="false"/>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="开始时间" prop="beginTime">
						<el-date-picker :disabled-date="publishDateAfter" v-model="form.beginTime" placeholder="开始时间" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="结束时间" prop="endTime">
						<el-date-picker :disabled-date="publishDateAfter" v-model="form.endTime" placeholder="结束时间" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item label="参与人员" prop="userRole">
				<select-user-dialog v-model:accountId="form.joinUser" :mode="true"/>
			</el-form-item>
			<el-form-item label="任务内容" >
				<sc-editor v-model="form.remark" placeholder="请输入" :templates="templates" :height="400" clearable  style="width: 100%;"></sc-editor>
			</el-form-item>
			<el-form-item label="相关附件" prop="attachId">
				<sc-upload-file :apiObj="apiObj"  v-model="fileList" :data="{module:'supervision'}" :showFileList="false" @success="addNewFile">
					<el-button type="primary" icon="el-icon-upload">上传附件</el-button>
				</sc-upload-file>
				<attach-menu v-model:attachIds="form.attachId" :roleFlag="4" :preview="true"></attach-menu>
			</el-form-item>
			<msg-box-check-box v-model:msgType="form.msgType" code="supervision"></msg-box-check-box>
		</el-form>
		<template #footer>
			<el-button @click="visible=false">取 消</el-button>
			<el-button v-if="mode!='show'" type="primary" :loading="isSaveing" @click="submit()">保 存</el-button>
		</template>
	</el-dialog>

</template>
<script>
import selectUserDialog from "@/views/module/selectUserDialog";
import msgBoxCheckBox from "@/views/module/msgBoxCheckBox";
import AttachMenu from '@/views/module/attachMenu'
import {defineAsyncComponent} from "vue";
const scEditor = defineAsyncComponent(() => import('@/components/scEditor'));
export default {
	emits: ['success', 'closed'],
	components: {
		msgBoxCheckBox,
		selectUserDialog,
		AttachMenu,
		scEditor
	},
	data() {
		return {
			visible: false,
			isSaveing: false,
			isShowMsg:false,
			mode: "add",
			templates: [],
			fileList:[],
			userList:[],
			apiObj:this.$API.file.attach.uploadFile,
			titleMap: {
				add: '发布督查事件',
				edit: '编辑督查事件',
			},
			form: {
				supervisionId:'',
				title: '',
				eventType: '',
				levelId: '',
				leadId:"",
				handedUser:"",
				beginTime:'',
				endTime:'',
				joinUser: '',
				remark: '',
				attachId:'',
				msgType:''
			},
			rules: {
				title: [
					{required: true, message: '事件标题不能为空', trigger: 'blur'}
				],
				type: [
					{required: true, message: '事件类型不能为空', trigger: 'blur'}
				],
				handedUser: [
					{required: true, message: '牵头人不能为空', trigger: 'blur'}
				],
				leadId: [
					{required: true, message: '督查领导不能为空', trigger: 'blur'}
				],
				beginTime: [
					{required: true, message: '开始时间不能为空', trigger: 'blur'}
				],
				endTime: [
					{required: true, message: '结束时间不能为空', trigger: 'blur'}
				]
			}
		}
	},
	mounted() {
		this.getSupervisionLeadList();
	},
	methods: {
		//显示
		open(mode = 'add') {
			this.mode = mode;
			this.visible = true;
			return this
		},
		publishDateAfter(time){
			return time.getTime()<(Date.now()-24*60*60*1000)
		},
		async getSupervisionLeadList(){
			let res = await this.$API.supervision.supervisionConfig.getSupervisionLeadList.get();
			if (res.code == 200) {
				this.userList = res.data;
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		submit() {
			this.$refs.dialogForm.validate(async (valid) => {
				if (valid) {
					this.isSaveing = true;
					var res;
					if (this.mode == "add") {
						res = await this.$API.supervision.supervision.insertSupervision.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.supervision.supervision.updateSupervision.post(this.form);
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
			this.form.supervisionId = data.supervisionId
			this.form.title = data.title
			this.form.eventType = data.eventType
			this.form.levelId = data.levelId
			this.form.leadId = data.leadId
			this.form.handedUser = data.handedUser
			this.form.beginTime = data.beginTime
			this.form.endTime = data.endTime
			this.form.joinUser = data.joinUser
			this.form.remark = data.remark
			this.form.msgType = data.msgType
			this.form.attachId = data.attachId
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
