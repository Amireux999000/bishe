<template>
	<el-dialog :title="titleMap[mode]" v-model="visible" :width="400" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" ref="dialogForm" label-width="100px" label-position="left">
			<el-form-item label="库房编号" prop="roomNumber">
				<el-input v-model="form.roomNumber" placeholder="库房编号" maxlength="48" clearable></el-input>
			</el-form-item>
			<el-form-item label="排序号" prop="sortNo">
				<el-input-number v-model="form.sortNo" :min="1" style="width: 100%;"></el-input-number>
			</el-form-item>
			<el-form-item label="库房图片">
				<sc-upload :apiObj="apiObj" v-model="picPath" title="开启剪裁" :cropper="true" :compress="0.5" :aspectRatio="0" @success="getFileName" style="height: 120px;width: 150px"></sc-upload>
			</el-form-item>
			<el-form-item label="库房地址" prop="address">
				<el-input v-model="form.address" placeholder="库房地址" clearable maxlength="150"></el-input>
			</el-form-item>
			<el-form-item label="库房管理员" prop="manager">
				<select-user-dialog v-model:accountId="form.manager" :mode="true"/>
			</el-form-item>
			<el-form-item label="是否启用" prop="status">
				<el-switch v-model="form.status" active-value="1" inactive-value="0"></el-switch>
			</el-form-item>
			<el-form-item label="备注说明">
				<el-input type="textarea" :rows="2" maxlength="180" placeholder="备注说明" v-model="form.remark"></el-input>
			</el-form-item>
		</el-form>
		<template #footer>
			<el-button @click="visible=false">取 消</el-button>
			<el-button type="primary" :loading="isSaveing" @click="submit()">保 存</el-button>
		</template>
	</el-dialog>
</template>

<script>
import selectUserDialog from "@/views/module/selectUserDialog.vue";
import config from "@/config";

export default {
	components: {
		selectUserDialog,
	},
	emits: ['success', 'closed'],
	data() {
		return {
			apiObj:this.$API.file.uploadImg,
			picPath:'',
			mode: "add",
			titleMap: {
				add: '创建库房',
				edit: '编辑库房'
			},
			frameCode:[],
			form: {
				roomId: "",
				roomNumber: "",
				sortNo:0,
				address: "",
				remark: "",
				pic:"",
				manager: "",
				status: "1"
			},
			rules: {
				roomNumber: [
					{required: true, message: '请填写库房编号！', trigger: 'change'}
				],
				address: [
					{required: true, message: '请填写库房地址！', trigger: 'change'}
				],
				manager: [
					{required: true, message: '库房管理员不能为空！', trigger: 'change'}
				],
				sortNo: [
					{required: true, message: '请输入排序', trigger: 'change'}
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
					if(this.frameCode!=null)
					{
						this.form.frameCode = this.frameCode.join(",");
					}
					var res;
					if(this.mode=="add")
					{
						this.isSaveing = true;
						res = await this.$API.archives.archivesRoom.insertArchivesRoom.post(this.form);
						this.isSaveing = false;
					}else if(this.mode=="edit")
					{
						this.isSaveing = true;
						res = await this.$API.archives.archivesRoom.updateArchivesRoom.post(this.form);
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
		getFileName(file)
		{
			this.form.pic = file.data.name
		},
		//表单注入数据
		setData(data) {
			this.form.roomId = data.roomId
			this.form.roomNumber = data.roomNumber
			this.form.sortNo = data.sortNo
			this.form.address = data.address
			this.form.pic = data.pic
			this.picPath = config.API_URL+"/get/file/getImg?img="+data.pic
			this.form.remark = data.remark
			this.form.status = data.status
			this.form.manager = data.manager
			this.form.frameCode = data.frameCode
			if(data.frameCode!=undefined)
			{
				this.frameCode = data.frameCode.split(",");
			}
		}
	}
}
</script>

<style>
</style>
