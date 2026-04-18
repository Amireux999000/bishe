<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" :disabled="mode=='show'" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="公告标题" prop="noticeTitle">
				<el-input v-model="form.noticeTitle" placeholder="公告标题" clearable maxlength="80"></el-input>
			</el-form-item>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="公告类型" prop="noticeType">
						<sc-select v-model="form.noticeType" :params="{code:'noticeType'}" :apiObj="$API.system.sysDic.getSysDicByCode" clearable filterable style="width: 100%" @change="getNoticeTemplateListByType"></sc-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="是否置顶" prop="isTop">
						<el-switch v-model="form.isTop" active-value="1" inactive-value="0"></el-switch>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="发布时间" prop="sendTime">
						<el-date-picker v-model="form.sendTime" placeholder="发布时间" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="结束时间" prop="endTime">
						<el-date-picker v-model="form.endTime" placeholder="结束时间" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="选择红头" prop="redHead">
						<el-select v-model="form.redHead" clearable filterable style="width: 100%">
							<el-option v-for="item in templateList" :key="item.templateId" :label="item.templateName" :value="item.templateId"></el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="附件权限" prop="attachRole">
						<el-radio-group v-model="form.attachRole">
							<el-radio-button label="1">查看</el-radio-button>
							<el-radio-button label="2">打印</el-radio-button>
							<el-radio-button label="3">下载</el-radio-button>
						</el-radio-group>
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item label="人员权限" prop="userRole">
				<select-user-dialog v-model:accountId="form.userRole" :mode="true"/>
			</el-form-item>
			<el-form-item label="部门权限">
				<select-dept-dialog v-model:deptId="form.deptRole" :mode="true"/>
			</el-form-item>
			<el-form-item label="职务权限">
				<select-user-level-dialog v-model:levelId="form.levelRole" :mode="true"/>
			</el-form-item>
			<el-form-item label="公告内容">
				<sc-editor v-model="form.content" placeholder="请输入" :templates="templates" :height="400" clearable  style="width: 100%;"></sc-editor>
			</el-form-item>
			<el-form-item label="公告附件" prop="attachId">
				<sc-upload-file :apiObj="apiObj"  v-model="fileList" :data="{module:'notice'}" :showFileList="false" @success="addNewFile">
					<el-button type="primary" icon="el-icon-upload">上传附件</el-button>
				</sc-upload-file>
				<attach-menu v-model:attachIds="form.attachId" :roleFlag="4" :preview="true"></attach-menu>
			</el-form-item>
			<msg-box-check-box v-model:msgType="form.msgType" code="notice"></msg-box-check-box>
		</el-form>
		<template #footer>
			<el-button @click="visible=false">取 消</el-button>
			<el-button v-if="mode!='show'" type="primary" :loading="isSaveing" @click="submit()">{{ btName }}</el-button>
		</template>
	</el-dialog>

</template>
<script>
import selectUserDialog from "@/views/module/selectUserDialog";
import selectDeptDialog from "@/views/module/selectDeptDialog";
import selectUserLevelDialog from "@/views/module/selectUserLevelDialog";
import {defineAsyncComponent} from "vue";
import msgBoxCheckBox from "@/views/module/msgBoxCheckBox";
import AttachMenu from '@/views/module/attachMenu'
const scEditor = defineAsyncComponent(() => import('@/components/scEditor'));
export default {
	emits: ['success', 'closed'],
	components: {
		selectUserLevelDialog,
		msgBoxCheckBox,
		selectUserDialog,
		selectDeptDialog,
		AttachMenu,
		scEditor
	},
	data() {
		return {
			visible: false,
			isSaveing: false,
			mode: "add",
			btName: "保存",
			titleMap: {
				add: '发布公告',
				edit: '编辑公告',
				show: '查看'
			},
			fileList:[],
			apiObj:this.$API.file.attach.uploadFile,
			templateList:[],
			templates: [],
			form: {
				noticeId:'',
				noticeTitle: '',
				noticeType: '',
				isTop: '0',
				sendTime:'',
				endTime:'',
				redHead:'',
				attachRole:'1',
				userRole: '',
				deptRole: '',
				levelRole: '',
				content:'',
				msgType:'',
				attachId:''
			},
			rules: {
				noticeTitle: [
					{required: true, message: '公告标题不能为空', trigger: 'blur'}
				],
				noticeType: [
					{required: true, message: '公告类型不能为空', trigger: 'blur'}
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
			if (this.mode == "add") {
				this.btName = "发布";
			} else {
				this.btName = "保存";
			}
			return this
		},
		submit() {
			this.$refs.dialogForm.validate(async (valid) => {
				if (valid) {
					this.isSaveing = true;
					var res;
					if (this.mode == "add") {
						res = await this.$API.info.notice.sendNotice.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.info.notice.updateNotice.post(this.form);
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
			this.form.noticeId = data.noticeId
			this.form.noticeTitle = data.noticeTitle
			this.form.noticeType = data.noticeType
			this.form.attachId = data.attachId
			this.form.isTop = data.isTop
			this.form.userRole = data.userRole
			this.form.deptRole = data.deptRole
			this.form.levelRole = data.levelRole
			this.form.sendTime = data.sendTime
			this.form.endTime = data.endTime
			this.form.content = data.content
			this.form.msgType = data.msgType
			this.getNoticeTemplateListByType();
		},
		revBpmData(data) {
			this.form.noticeTitle = data.title
			this.form.attachId = data.attachId
			this.form.content = data.content
			this.getNoticeTemplateListByType();
		},
		async getNoticeTemplateListByType()
		{
			var res = await this.$API.info.notice.getNoticeTemplateListByType.get({noticeType:this.form.noticeType});
			if(res.code == 200){
				this.templateList = res.data;
			}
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
