<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" :disabled="mode=='show'" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="项目名称" prop="title">
				<el-input v-model="form.title" placeholder="项目名称" clearable maxlength="80"></el-input>
			</el-form-item>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="项目类型" prop="projectType">
						<sc-select v-model="form.projectType" :params="{code:'budgetProType'}" :apiObj="$API.system.sysDic.getSysDicByCode" clearable filterable style="width: 100%"></sc-select>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="项目编号" prop="projectCode">
						<el-input v-model="form.projectCode" placeholder="项目编号" clearable maxlength="80"></el-input>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="项目负责人" prop="chargeUser">
						<select-user-dialog v-model:accountId="form.chargeUser" :mode="false"/>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="预算总费用" prop="totalCost">
						<el-input-number v-model="form.totalCost" placeholder="预算总费用" clearable></el-input-number>/万元
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="24">
					<el-form-item label="项目参与人" prop="joinUser">
						<select-user-dialog v-model:accountId="form.joinUser" :mode="true"/>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row :gutter="24">
				<el-col :lg="12">
					<el-form-item label="开始时间" prop="beginTime">
						<el-date-picker v-model="form.beginTime" placeholder="开始时间" type="date" value-format="YYYY-MM-DD" style="width: 100%;"></el-date-picker>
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
					<el-form-item label="所属账套" prop="budgetAccount">
						<el-cascader v-model="form.budgetAccount" :options="budgetAccountList" :props="budgetAccountProps" clearable :show-all-levels="false" style="width: 100%;"></el-cascader>
					</el-form-item>
				</el-col>
				<el-col :lg="12">
					<el-form-item label="资金出处" prop="cashFrom">
						<el-input v-model="form.cashFrom" placeholder="资金出处" clearable maxlength="80"></el-input>
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item label="项目说明">
				<sc-editor v-model="form.remark" placeholder="请输入" :templates="templates" :height="400" clearable  style="width: 100%;"></sc-editor>
			</el-form-item>
			<el-form-item label="项目附件" prop="attachId">
				<sc-upload-file :apiObj="apiObj"  v-model="fileList" :data="{module:'budget'}"  :showFileList="false" @success="addNewFile">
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
import selectUserDialog from "@/views/module/selectUserDialog";
import {defineAsyncComponent} from "vue";
import AttachMenu from '@/views/module/attachMenu'
const scEditor = defineAsyncComponent(() => import('@/components/scEditor'));
export default {
	emits: ['success', 'closed'],
	components: {
		selectUserDialog,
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
				add: '创建项目',
				edit: '编辑项目',
				show: '查看'
			},
			budgetAccountList: [],
			budgetAccountProps: {
				label:"title",
				value: "budgetAccountId",
				emitPath: false,
				checkStrictly: true
			},
			fileList:[],
			apiObj:this.$API.file.attach.uploadFile,
			templates: [],
			form: {
				projectId:'',
				title: '',
				projectType: '',
				projectCode: '',
				chargeUser:'',
				totalCost:0,
				joinUser:'',
				beginTime:'',
				endTime:'',
				budgetAccount:'',
				cashFrom:'',
				remark:'',
				attachId:''
			},
			rules: {
				title: [
					{required: true, message: '项目名称不能为空！', trigger: 'blur'}
				],
				projectType: [
					{required: true, message: '项目类型不能为空！', trigger: 'blur'}
				],
				projectCode: [
					{required: true, message: '项目编号不能为空！', trigger: 'blur'}
				],
				beginTime:[
					{required: true, message: '开始时间不能为空！', trigger: 'blur'}
				],
				endTime:[
					{required: true, message: '结束时间不能为空！', trigger: 'blur'}
				]
			}
		}
	},
	mounted() {
		this.getAllBudgetAccountList();
	},
	methods: {
		async getAllBudgetAccountList(){
			var res = await this.$API.finance.budget.getAllBudgetAccountList.get();
			this.budgetAccountList = res.data;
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
						res = await this.$API.finance.budget.insertBudgetProject.post(this.form);
					} else if (this.mode == "edit") {
						res = await this.$API.finance.budget.updateBudgetProject.post(this.form);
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
			this.form.projectId = data.projectId
			this.form.title = data.title
			this.form.projectType = data.projectType
			this.form.projectCode = data.projectCode
			this.form.chargeUser = data.chargeUser
			this.form.totalCost = data.totalCost
			this.form.joinUser = data.joinUser
			this.form.beginTime = data.beginTime
			this.form.endTime = data.endTime
			this.form.budgetAccount = data.budgetAccount
			this.form.cashFrom = data.cashFrom
			this.form.remark = data.remark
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
