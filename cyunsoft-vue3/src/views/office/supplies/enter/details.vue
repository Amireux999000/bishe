<template>
	<el-drawer title="物资详情" v-model="visible" :size="800" destroy-on-close @closed="$emit('closed')">
		<el-container v-loading="loading">
			<el-main>
				<el-form>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="排序号" prop="sortNo">{{form.sortNo}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="物资编号" prop="suppliesCode">{{form.suppliesCode}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="物资名称" prop="suppliesName">{{form.suppliesName}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="所属分类" prop="sortId">{{form.sortName}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="数量" prop="quantity">{{form.quantity}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="计量单位" prop="unit">{{form.unitName}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="物资品牌" prop="brand">{{form.brand}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="物资型号" prop="model">{{form.model}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-form-item label="备注说明">{{form.remark}}
					</el-form-item>
				</el-form>
				<el-footer style="text-align: center;">
					<el-button @click="visible=false">关闭</el-button>
				</el-footer>
			</el-main>
		</el-container>
	</el-drawer>
</template>

<script>
export default {
	emits: ['success', 'closed'],
	components: {
	},
	data() {
		return {
			loading: false,
			form: {
				suppliesId: '',
				sortNo: 0,
				suppliesName: '',
				suppliesCode: '',
				sortName: '',
				brand:'',
				model:'',
				quantity:0,
				unitName:'',
				ownDept:'',
				remark: '',
			},
			visible: false,
			isSaveing: false,
		}
	},
	mounted() {

	},
	methods: {
		//显示
		open(model){
			this.model=model;
			this.visible = true;
			return this;
		},
		//表单注入数据
		setData(data){
			this.form.suppliesId = data.suppliesId
			this.form.sortNo = data.sortNo
			this.form.suppliesName = data.suppliesName
			this.form.suppliesCode = data.suppliesCode
			this.form.sortName = data.sortName
			this.form.brand = data.brand
			this.form.quantity = data.quantity
			this.form.unitName = data.unitName
			this.form.model = data.model
			this.form.ownDept = data.ownDept
			this.form.remark = data.remark
		},
	}
}
</script>

<style>
</style>
