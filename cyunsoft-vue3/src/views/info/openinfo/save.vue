<template>
	<el-dialog title="政务公开对话框" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="政务标题" prop="title">
				<el-input v-model="form.title" placeholder="政务标题" maxlength="80" clearable></el-input>
			</el-form-item>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="排序号" prop="sortNo">
						<el-input-number v-model="form.sortNo" placeholder="排序号" maxlength="80" clearable></el-input-number>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="信息类型" prop="infoType">
						<sc-select v-model="form.infoType" :params="{code:'infoType'}" :apiObj="$API.system.sysDic.getSysDicByCode" clearable filterable style="width: 100%"></sc-select>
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
					<el-form-item label="终止时间" prop="endTime">
						<el-date-picker v-model="form.endTime" placeholder="终止时间" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item label="信息内容">
				<sc-editor v-model="form.content" placeholder="请输入" :templates="templates" :height="400" clearable  style="width: 100%;"></sc-editor>
			</el-form-item>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="是否生效" prop="status">
						<el-switch v-model="form.status" active-value="1" inactive-value="0"></el-switch>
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
			<el-form-item label="相关附件" prop="attachId">
				<sc-upload-file :apiObj="apiObj"  v-model="fileList" :data="{module:'openinfo'}" :showFileList="false" @success="addNewFile">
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
import {defineAsyncComponent} from "vue";
import AttachMenu from "@/views/module/attachMenu.vue";
const scEditor = defineAsyncComponent(() => import('@/components/scEditor'));
export default {
	emits: ['success', 'closed'],
	components: {
		AttachMenu,
		scEditor
	},
	data() {
		return {
			visible: false,
			isSaveing: false,
			mode: "add",
			templates: [],
			fileList:[],
			apiObj:this.$API.file.attach.uploadFile,
			form: {
				recordId:'',
				title: '',
				sortNo: 0,
				infoType: '',
				sendTime: '',
				status: '1',
				attachRole:'3',
				attachId: '',
				content:'',
				msgType:''
			},
			rules: {
				title: [
					{required: true, message: '政务标题不能为空', trigger: 'blur'}
				],
				infoType:[
					{required: true, message: '信息类型不能为空', trigger: 'blur'}
				],
				sendTime:[
					{required: true, message: '发布时间不能为空', trigger: 'blur'}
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
						res = await this.$API.info.openInfo.insertOpenInfo.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.info.openInfo.updateOpenInfo.post(this.form);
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
			this.form.infoType = data.infoType
			this.form.sortNo = data.sortNo
			this.form.content = data.content
			this.form.attachId = data.attachId
			this.form.attachRole = data.attachRole
			this.form.sendTime = data.sendTime
			this.form.endTime = data.endTime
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
