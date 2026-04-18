<template>
	<el-drawer title="学习记录详情" v-model="visible" :size="800" destroy-on-close @closed="$emit('closed')">
		<el-container v-loading="loading">
			<el-main>
				<el-form>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="排序号" prop="sortNo">{{form.sortNo}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="关联人员" prop="userId">{{form.userName}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="学校名称" prop="schoolName">{{form.schoolName}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="所学专业" prop="major">{{form.major}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="所获学位" prop="highsetDegree">{{form.highsetDegreeName}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="证明人" prop="cerifier">{{form.cerifier}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="入学日期" prop="beginTime">{{form.beginTime}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="毕业日期" prop="endTime">{{form.endTime}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-form-item label="获取证书">{{form.cerificate}}
					</el-form-item>
					<el-form-item label="获奖情况">{{form.honor}}
					</el-form-item>
					<el-form-item label="证照备注">{{form.remark}}
					</el-form-item>
					<el-form-item label="证照附件" v-if="form.attachId!=''">
						<attach-menu :attachIds="form.attachId" :roleFlag="3" :preview="true"></attach-menu>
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
import AttachMenu from '@/views/module/attachMenu'
export default {
	emits: ['success', 'closed'],
	components: {
		AttachMenu,
	},
	data() {
		return {
			loading: false,
			form: {
				recordId: '',
				sortNo: '',
				userName: '',
				schoolName: '',
				major: '',
				highsetDegreeName: "",
				cerifier:"",
				beginTime: '',
				endTime: '',
				cerificate:'',
				honor:'',
				attachId: '',
				remark: ''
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
			this.form.recordId = data.recordId
			this.form.sortNo = data.sortNo
			this.form.userName = data.userName
			this.form.schoolName = data.schoolName
			this.form.highsetDegreeName = data.highsetDegreeName
			this.form.cerifier = data.cerifier
			this.form.beginTime = data.beginTime
			this.form.endTime = data.endTime
			this.form.cerificate = data.cerificate
			this.form.honor = data.honor
			this.form.attachId = data.attachId
			this.form.remark = data.remark
		},
	}
}
</script>

<style>
</style>
