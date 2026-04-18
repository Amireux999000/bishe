<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="日志标题" prop="title">
				<el-input v-model="form.title" placeholder="日志标题" clearable></el-input>
			</el-form-item>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="日志日期" prop="diaryDay">
						<el-date-picker :disabled-date="publishDateAfter" v-model="form.diaryDay" placeholder="日志日期" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="日志类型" prop="diaryType">
						<el-radio-group v-model="form.diaryType">
							<el-radio-button label="1">工作日志</el-radio-button>
							<el-radio-button label="2">个人日志</el-radio-button>
						</el-radio-group>
					</el-form-item>
				</el-col>
			</el-row>
			<div v-if="form.diaryType==1">
				<el-form-item label="分享人员" prop="userRole" v-if="diaryConfig.shareStatus=='2'">
					<select-user-dialog v-model:accountId="form.userRole" :mode="true"/>
				</el-form-item>
				<el-form-item label="分享部门" v-if="diaryConfig.shareStatus=='2'">
					<select-dept-dialog v-model:deptId="form.deptRole" :mode="true"/>
				</el-form-item>
				<el-form-item label="分享职务" v-if="diaryConfig.shareStatus=='2'">
					<select-user-level-dialog v-model:levelId="form.levelRole" :mode="true"/>
				</el-form-item>
			</div>
			<el-form-item label="日志内容">
				<sc-editor v-model="form.content" placeholder="请输入" :templates="templates" :height="400" clearable style="width: 100%;"></sc-editor>
			</el-form-item>
			<el-form-item label="附件权限" prop="attachRole">
				<el-radio-group v-model="form.attachRole">
					<el-radio-button label="1">查看</el-radio-button>
					<el-radio-button label="2">打印</el-radio-button>
					<el-radio-button label="3">下载</el-radio-button>
				</el-radio-group>
			</el-form-item>
			<el-form-item label="相关附件" prop="attachId">
				<sc-upload-file :apiObj="apiObj" v-model="fileList" :data="{module:'diary'}" :showFileList="false" @success="addNewFile">
					<el-button type="primary" icon="el-icon-upload">上传附件</el-button>
				</sc-upload-file>
				<attach-menu v-model:attachIds="form.attachId" :roleFlag="4" :preview="true"></attach-menu>
			</el-form-item>
			<msg-box-check-box v-model:msgType="form.msgType" code="diary"></msg-box-check-box>
		</el-form>
		<template #footer>
			<el-button @click="visible=false">取 消</el-button>
			<el-button v-if="mode!='show'" type="primary" :loading="isSaveing" @click="submit()">发 布</el-button>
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
			dialog: {
				isShow: false
			},
			visible: false,
			isSaveing: false,
			isShowMsg: false,
			mode: "add",
			apiObj: this.$API.file.attach.uploadFile,
			fileList: [],
			diaryConfig: {},
			titleMap: {
				add: '填报工作日志',
				edit: '编辑工作日志',
			},
			templates: [],
			form: {
				diaryId: '',
				title: '',
				diaryDay: '',
				diaryType: '1',
				content: '',
				userRole: '',
				deptRole: '',
				levelRole: '',
				attachId: '',
				attachRole: '1',
				msgType: ''
			},
			rules: {
				title: [
					{required: true, message: '日志标题不能为空', trigger: 'blur'}
				],
				content:[
					{required: true, message: '日志内容不能为空', trigger: 'blur'}
				]
			}
		}
	},
	watch: {
		'diaryConfig': {
			handler(val) {
				if (val && this.mode == 'add') {
					this.form.content = this.diaryConfig.template;
				}
			}
		},
	},
	mounted() {
	},
	methods: {
		publishDateAfter(time){
			return ((time.getTime()+(this.diaryConfig.lockDay*24*60*60*1000)) < Date.now() || time.getTime()>Date.now());
		},
		//显示
		open(mode = 'add') {
			this.mode = mode;
			this.visible = true;
			this.getDiaryConfig();
			return this
		},
		submit() {
			this.$refs.dialogForm.validate(async (valid) => {
				if (valid) {
					this.isSaveing = true;
					var res;
					if (this.mode == "add") {
						res = await this.$API.office.diary.createDiary.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.office.diary.updateDiary.post(this.form);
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
			this.form.diaryId = data.diaryId
			this.form.title = data.title
			this.form.diaryDay = data.diaryDay
			this.form.diaryType = data.diaryType
			this.form.userRole = data.userRole
			this.form.deptRole = data.deptRole
			this.form.levelRole = data.levelRole
			this.form.content = data.content
			this.form.attachRole = data.attachRole
			this.form.attachId = data.attachId
			this.form.msgType = data.msgType
			this.getDiaryConfig();
		},
		async getDiaryConfig() {
			var res = await this.$API.office.diary.getDiaryConfig.get();
			if (res.code == 200) {
				this.diaryConfig = res.data;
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
