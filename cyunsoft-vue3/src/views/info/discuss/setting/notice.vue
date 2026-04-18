<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" :width="600" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="公告标题" prop="title">
				<el-input v-model="form.title" placeholder="公告标题" maxlength="48" clearable></el-input>
			</el-form-item>
			<el-form-item label="公告类型" prop="noticeType">
				<sc-select v-model="form.noticeType" :params="{code:'discussNoticeType'}" :apiObj="$API.system.sysDic.getSysDicByCode" clearable filterable style="width: 100%"></sc-select>
			</el-form-item>
			<el-form-item label="公告内容">
				<el-input type="textarea" :rows="2" maxlength="380" placeholder="公告内容" v-model="form.remark"></el-input>
			</el-form-item>
		</el-form>
		<template #footer>
			<el-button @click="visible=false">取 消</el-button>
			<el-button type="primary" :loading="isSaveing" @click="submit()">保 存</el-button>
		</template>
	</el-dialog>
</template>

<script>
import selectUserDialog from "@/views/module/selectUserDialog";
import selectDeptDialog from "@/views/module/selectDeptDialog";
import selectUserLevelDialog from "@/views/module/selectUserLevelDialog";

export default {
	components: {
		selectUserDialog,
		selectDeptDialog,
		selectUserLevelDialog
	},
	emits: ['success', 'closed'],
	data() {
		return {
			mode: "add",
			titleMap: {
				add: '发布公告',
				edit: '编辑公告'
			},
			form: {
				recordId: "",
				title: "",
				noticeType: "",
				remark: "",
			},
			rules: {
				title: [
					{required: true, message: '公告标题不能为空'}
				],
				noticeType: [
					{required: true, message: '公告类型不能为空'}
				],
				remark: [
					{required: true, message: '公告内容不能为空'}
				],
			},
			visible: false,
			isSaveing: false,
		}
	},
	mounted() {

	},
	methods: {
		//显示
		open(mode = 'add') {
			this.mode = mode;
			this.visible = true;
			return this;
		},
		//表单提交方法
		submit() {
			this.$refs.dialogForm.validate(async (valid) => {
				if (valid) {
					var res;
					if (this.mode == "add") {
						this.isSaveing = true;
						res = await this.$API.info.discuss.insertDiscussNotice.post(this.form);
						this.isSaveing = false;
					} else if (this.mode == "edit") {
						this.isSaveing = true;
						res = await this.$API.info.discuss.updateDiscussNotice.post(this.form);
						this.isSaveing = false;
					}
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
		//表单注入数据
		setData(data) {
			this.form.recordId = data.recordId
			this.form.title = data.title
			this.form.noticeType = data.noticeType
			this.form.remark = data.remark
		}
	}
}
</script>

<style>
</style>
