<template>
	<el-dialog :title="titleMap" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="组件标题" prop="title">
				<el-input v-model="form.title" placeholder="组件标题" maxlength="80" clearable></el-input>
			</el-form-item>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="排序号" prop="sortNo">
						<el-input v-model="form.sortNo" placeholder="排序号" type="number" maxlength="6" clearable></el-input>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="组件名称" prop="name">
						<el-input v-model="form.name" placeholder="组件名称" maxlength="80" clearable></el-input>
					</el-form-item>
				</el-col>
			</el-row>
			<el-divider>组件代码</el-divider>
			<sc-code-editor ref="editor" v-model="form.itemHtml" mode="javascript" height="400" theme="darcula"
							:options="{autoRefresh: true}"></sc-code-editor>
			<el-form-item label="是否启用" prop="status">
				<el-switch v-model="form.status" active-value="1" inactive-value="0"></el-switch>
			</el-form-item>
			<el-form-item label="备注说明" prop="remark">
				<el-input v-model="form.remark" placeholder="备注说明" type="textarea" maxlength="380" rows="3" show-word-limit clearable></el-input>
			</el-form-item>
		</el-form>
		<template #footer>
			<el-button @click="visible=false">取 消</el-button>
			<el-button v-if="mode!='show'" type="primary" :loading="isSaveing" @click="submit()">确 定</el-button>
		</template>
	</el-dialog>

</template>
<script>
import {defineAsyncComponent} from "vue";
const scCodeEditor = defineAsyncComponent(() => import('@/components/scCodeEditor'));
export default {
	emits: ['success', 'closed'],
	components: {
		scCodeEditor
	},
	data() {
		return {
			visible: false,
			isSaveing: false,
			mode: "add",
			titleMap: "门户组件对话框",
			form: {
				itemId:'',
				sortNo:0,
				title: '',
				name: '',
				status: '1',
				itemHtml: '',
				remark:'',
			},
			rules: {
				name: [
					{required: true, message: '组件名称不能为空', trigger: 'blur'}
				],
				sortNo: [
					{required: true, message: '排序号不能为空', trigger: 'blur'}
				],
				title: [
					{required: true, message: '组件标题不能为空', trigger: 'blur'}
				],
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
						res = await this.$API.system.sysPortalItem.insertSysPortalItem.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.system.sysPortalItem.updateSysPortalItem.post(this.form);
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
			this.form.sortNo=data.sortNo
			this.form.itemId = data.itemId
			this.form.title = data.title
			this.form.status = data.status
			this.form.name = data.name
			this.form.itemHtml = data.itemHtml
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
