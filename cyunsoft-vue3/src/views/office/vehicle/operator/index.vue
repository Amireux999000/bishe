<template>
	<el-container>
		<el-aside>
		</el-aside>
		<el-container>
			<el-main class="nopadding">
				<el-card header="车辆调度设置">
					<el-form-item label="调度员">
						<select-user-dialog v-model:accountId="form.optUser" :mode="true"/>
					</el-form-item>
					<div style="text-align: center">
						<el-button type="primary" :loading="isSaveing" @click="submit()">保 存</el-button>
					</div>
				</el-card>
			</el-main>

		</el-container>
		<el-aside>
		</el-aside>
	</el-container>
</template>

<script>
import selectUserDialog from "@/views/module/selectUserDialog";
export default {
	name: 'Vehicle Operator User Setting',
	components: {
		selectUserDialog
	},
	data() {
		return {
			isSaveing: false,
			form:{
				optUser:''
			}
		}
	},
	mounted() {
		this.getVehicleOperatorByOrgId();
	},
	methods:{
		async getVehicleOperatorByOrgId() {
			var res = await this.$API.office.vehicle.getVehicleOperatorByOrgId.get();
			if (res.code == 200) {
				if(res.data!=null)
				{
					this.form.optUser = res.data.optUser;
				}
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async submit(){
			this.isSaveing = true;
			var res = await this.$API.office.vehicle.setVehicleOperator.post(this.form);
			this.isSaveing = false;
			if (res.code == 200) {
				this.visible = false;
				this.$message.success("操作成功")
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		}
	}
}
</script>

<style>
</style>
