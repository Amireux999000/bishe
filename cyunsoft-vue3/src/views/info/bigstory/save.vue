<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" :disabled="mode=='show'" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="事记标题" prop="title">
				<el-input v-model="form.title" placeholder="事记标题" clearable maxlength="80"></el-input>
			</el-form-item>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="事记类型" prop="eventType">
						<sc-select v-model="form.eventType" :params="{code:'bigStoryType'}" :apiObj="$API.system.sysDic.getSysDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="事件日期" prop="happenTime">
						<el-date-picker v-model="form.happenTime" placeholder="事件日期" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item label="事件图片">
				<sc-upload-multiple
					v-model="form.mainPic"
					:apiObj="apiObjImg"
					title="Logo尺寸100*100"
					tip="请上传图像格式文件"
				></sc-upload-multiple>
			</el-form-item>
			<el-form-item label="事件摘要">
				<sc-editor v-model="form.content" placeholder="请输入" :height="400" clearable style="width: 100%;"></sc-editor>
			</el-form-item>
			<el-form-item label="相关附件" prop="attachId">
				<sc-upload-file :apiObj="apiObj" v-model="fileList" :data="{module:'bigstory'}" :showFileList="false" @success="addNewFile"
								tip="只能上传单个文件不要超过10M,请上传Word格式文件" accept="application/msword,application/vnd.openxmlformats-officedocument.wordprocessingml.document">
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
import AttachMenu from '@/views/module/attachMenu'
import {defineAsyncComponent} from "vue";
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
			titleMap: {
				add: '发布大记事',
				edit: '编辑大记事',
				show: '查看'
			},
			fileList: [],
			apiObj: this.$API.file.attach.uploadFile,
			apiObjImg:this.$API.file.uploadImg,
			form: {
				recordId: '',
				title: '',
				eventType: '',
				happenTime: '',
				mainPic: '',
				content: '',
				attachId: ''
			},
			rules: {
				title: [
					{required: true, message: '事记标题不能为空', trigger: 'blur'}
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
					let res;
					if (this.mode == "add") {
						res = await this.$API.info.bigStory.insertBigStory.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.info.bigStory.updateBigStory.post(this.form);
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
			this.form.eventType = data.eventType
			this.form.happenTime = data.happenTime
			this.form.mainPic = data.mainPic
			this.form.content = data.content
			this.form.attachId = data.attachId
		},
		addNewFile(res, file)
		{
			let tArr = [];
			if(this.form.attachId)
			{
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
