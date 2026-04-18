<template>
	<el-container v-loading="loading">
		<el-main class="nopadding">
			<el-header>
				<el-input placeholder="筛选" v-model="groupFilterText" clearable></el-input>
			</el-header>
			<el-tree ref="group" class="menu" node-key="id" :data="group" :props="groupsProps" :current-node-key="''" :highlight-current="true" :expand-on-click-node="false" :filter-node-method="groupFilterNode" @node-click="groupClick">
				<template #default="{data}">
					<el-icon v-if="data.sex=='1'" color="#409EFF">
						<el-icon-user-filled/>
					</el-icon>
					<el-icon v-else-if="data.sex=='0'" style="color: #F56C6C !important;">
						<el-icon-user-filled/>
					</el-icon>
					<el-icon v-else-if="data.sex=='2'">
						<el-icon-user-filled/>
					</el-icon>
					<el-icon v-else>
						<component :is="data.icon==undefined?'el-icon-office-building':data.icon"/>
					</el-icon>
					<span class="code">{{ data.name }}</span>

				</template>
			</el-tree>
		</el-main>
		<el-footer style="padding:10px;text-align: right;">
			<el-button circle icon="el-icon-refresh" @click="refresh"></el-button>
		</el-footer>
	</el-container>
	<userInfo v-if="dialog.details" ref="userInfoDialog" @closed="dialog.details=false"></userInfo>
</template>

<script>
import userInfo from './userInfo'
	export default {
		components: {
			userInfo
		},
		data() {
			return {
				dialog:{
					details:false
				},
				groupFilterText:'',
				group: [],
				groupsProps: {
					label: "name",
					value: "id"
				},
				loading: false,
			}
		},
		watch: {
			groupFilterText(val) {
				this.$refs.group.filter(val);
			}
		},
		mounted() {
			this.getData()
		},
		methods: {
			async getData(){
				this.loading = true
				let res = await this.$API.system.user.getAllUserForTree.get();
				this.group = res.data;
				this.loading = false
			},
			refresh(){
				this.getData()
			},
			//树过滤
			groupFilterNode(value, data) {
				if (!value) return true;
				return data.name.indexOf(value) !== -1;
			},
			async groupClick(data) {
				if(data.children==undefined)
				{
					this.dialog.details = true
					this.$nextTick(() => {
						this.$refs.userInfoDialog.open().setData({accountId:data.id})
					})
				}
			},

		}
	}
</script>

<style scoped>
	.user-bar-tasks-item {margin-bottom: 10px;}
	.user-bar-tasks-item:hover {border-color: var(--el-color-primary);}
	.user-bar-tasks-item-body {display: flex;}
	.user-bar-tasks-item-body .taskIcon {width: 45px;height: 45px;background: var(--el-color-primary-light-9);margin-right: 20px;display: flex;justify-content:center;align-items: center;color: var(--el-color-primary);border-radius:20px;}
	.user-bar-tasks-item-body .taskMain {flex: 1;}
	.user-bar-tasks-item-body .title h2 {font-size: 15px;}
	.user-bar-tasks-item-body .title p {font-size: 12px;color: #999;margin-top: 5px;}
	.user-bar-tasks-item-body .bottom {display: flex;justify-content: space-between;align-items: center;padding-top: 20px;}
</style>
