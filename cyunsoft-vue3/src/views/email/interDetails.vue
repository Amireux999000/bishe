<template>
	<el-drawer title="信息详情" v-model="visible" :size="800" destroy-on-close @closed="$emit('closed')">
		<el-container v-loading="loading">
			<el-main>
				<el-form>
					<el-form-item label="发件组织">
						<span style="font-weight: 600;font-size: 16px">{{form.fromOrgName}}</span>
					</el-form-item>
					<el-form-item label="发件人">
						<div style="width: 100%;">
							<el-avatar :src="form.avatar" size="small" style="margin-top: 5px;"></el-avatar>
							<span style="position: absolute;margin-left: 15px">{{form.fromUserName}}</span>
							<span style="float: right">
								<div>
									<el-icon style="margin-right: 10px;"><el-icon-clock/></el-icon>{{form.createTime}}
								</div>
							</span>
						</div>
					</el-form-item>
					<el-form-item label="信息标题">
						<span style="font-weight: 600;font-size: 16px">{{form.subject}}</span>
					</el-form-item>
					<el-form-item label="信息内容">
						<div v-html="form.content"></div>
					</el-form-item>
					<el-form-item label="相关附件" v-if="form.attachId!=''">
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
				subject:"",
				content:"",
				attachId:"",
				fromUserName:"",
				fromOrgName:"",
				avatar:"",
				createTime:""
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
			this.form.subject=data.subject
			this.form.content=data.content
			this.form.attachId=data.attachId
			this.form.fromUserName=data.fromUserName
			this.form.fromOrgName = data.fromOrgName,
			this.form.avatar=data.avatar
			this.form.createTime=data.createTime
		},
	}
}
</script>

<style>
</style>
