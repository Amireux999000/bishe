<template>
	<el-dialog  title="用户详情" v-model="visible" :width="500" destroy-on-close custom-class="details_class" @closed="$emit('closed')">
		<el-container v-loading="loading">
			<el-main class="nopadding">
				<el-image style="width: 150px;height: 200px;position: absolute;right: 10px;" :src="form.avatar"></el-image>
				<el-form-item label="姓名">
					{{form.userName}}
				</el-form-item>
				<el-form-item label="性别">
					<el-button type="primary" size="small" v-if="form.sex==='1'">男</el-button>
					<el-button type="danger" size="small" v-else-if="form.sex==='0'">女</el-button>
					<el-button type="info" size="small" v-else>保密</el-button>
				</el-form-item>
				<el-form-item label="所在部门">
					{{form.deptName}}
				</el-form-item>
				<el-form-item label="行政职务">
					{{form.levelName}}
				</el-form-item>
				<el-form-item label="主管领导">
					{{form.leadUserName}}
				</el-form-item>
				<el-form-item label="员工工号">
					{{form.workId}}
				</el-form-item>
				<el-divider content-position="center">联系方式</el-divider>
				<el-form-item label="电子邮件">
					{{tool.crypto.convertData(form.email)}}
				</el-form-item>
				<el-form-item label="座机号码">
					{{form.tel}}
				</el-form-item>
				<el-form-item label="移动电话">
					{{tool.crypto.convertData(form.phone)}}
				</el-form-item>
			</el-main>
		</el-container>
	</el-dialog>
</template>
<script>
import tool from "@/utils/tool";

export default {
	name: 'User Info Details',
	computed: {
		tool() {
			return tool
		}
	},
	components: {
	},
	data() {
		return {
			form:{
				userName:'',
				sex:'',
				pinYin:'',
				deptName:'',
				levelName:'',
				leadUserName:''
			},
			model:"read",
			visible: false,
			isSaveing: false,
		}
	},
	mounted() {
	},
	methods:{
		open(model){
			this.model=model;
			this.visible = true;
			return this;
		},
		async setData(data){
			var res = await this.$API.system.user.getUserInfoById.get({accountId:data.accountId});
			if(res.code==200)
			{
				this.form = res.data;
			}
		},

	}

}
</script>

<style>
.details_class .el-dialog__body{
	padding-top: 10px ;
}
</style>
