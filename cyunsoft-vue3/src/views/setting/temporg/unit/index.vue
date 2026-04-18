<template>
	<el-main>
		<el-row :gutter="15">
			<el-col :xl="6" :lg="6" :md="8" :sm="12" :xs="24" v-for="item in list" :key="item.taskId">
				<el-card class="task task-item" shadow="hover">
					<h2>{{ item.orgName }}</h2>
					<ul>
						<li>
							<h4>电话:{{ item.orgTel }}</h4>
						</li>
						<li>
							<h4>传真:{{ item.orgFax }}</h4>
						</li>
						<li>
							<h4>邮箱:{{ item.orgEmail }}</h4>
						</li>
						<li>
							<h4>地址:{{ item.orgAdd }}</h4>
						</li>
						<li style="overflow: auto;height: 30px">
							{{item.remark}}
						</li>
					</ul>
					<div class="bottom">
						<div class="state">
							<el-switch v-model="item.status" @change="changeSwitch($event, item)" :loading="item.$switch_status" active-value="0" inactive-value="1"></el-switch>
						</div>
						<div class="handler">
							<el-dropdown trigger="click">
								<el-button type="primary" icon="el-icon-more" circle plain></el-button>
								<template #dropdown>
									<el-dropdown-menu>
										<el-dropdown-item @click="edit(item)">编辑</el-dropdown-item>
										<el-dropdown-item @click="del(item)" divided>删除</el-dropdown-item>
									</el-dropdown-menu>
								</template>
							</el-dropdown>
						</div>
					</div>
				</el-card>
			</el-col>
			<el-col :xl="6" :lg="6" :md="8" :sm="12" :xs="24">
				<el-card class="task task-add" shadow="never" @click="add">
					<el-icon>
						<el-icon-plus/>
					</el-icon>
					<p>添加虚拟组织</p>
				</el-card>
			</el-col>
		</el-row>
	</el-main>

	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSuccess" @closed="dialog.save=false"></save-dialog>
</template>

<script>
import saveDialog from './save'
export default {
	name: 'task',
	components: {
		saveDialog
	},
	provide() {
		return {
			list: this.list
		}
	},
	data() {
		return {
			dialog: {
				save: false
			},
			list: []
		}
	},
	mounted() {
		this.getTempUnitList();
	},
	methods: {
		async changeSwitch(val, item)
		{
			item.status = item.status == '1' ? '0' : '1'
			item.$switch_status = true;
			delete item.$switch_status;
			item.status = val;
			var res = await this.$API.system.tempOrg.update.post({tempOrgId: item.tempOrgId, status: item.status});
			if (res.code == 200) {
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async getTempUnitList() {
			var res = await this.$API.system.tempOrg.getTempUnitList.get();
			this.list = res.data;
		},
		add() {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open()
			})
		},
		edit(org) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open('edit').setData(org)
			})
		},
		async deleteTempUnit(org) {
			const loading = this.$loading();
			var res = await this.$API.system.tempOrg.delete.post({tempOrgId:org.tempOrgId});
			if (res.code == 200) {
				this.list.splice(this.list.findIndex(item => item.tempOrgId === org.tempOrgId), 1)
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
			loading.close();
		},
		async del(org) {
			await this.$confirm(`确认删除 ${org.orgName} 虚拟组织吗？`, '提示', {
				type: 'warning',
				confirmButtonText: '删除',
				confirmButtonClass: 'el-button--danger'
			}).then(() => {
				this.deleteTempUnit(org);
			}).catch(() => {
				//取消
			})
		},
		//本地更新数据
		handleSuccess(data, mode) {
			if (mode == 'add') {
				data.tempOrgId = new Date().getTime()
				this.list.push(data)
			} else if (mode == 'edit') {
				this.list.filter(item => item.tempOrgId === data.tempOrgId).forEach(item => {
					Object.assign(item, data)
				})
			}
		}
	}
}
</script>

<style scoped>
.task {
	height: 250px;
}

.task-item h2 {
	font-size: 15px;
	color: #3c4a54;
	padding-bottom: 15px;
}

.task-item li {
	list-style-type: none;
	margin-bottom: 10px;
}

.task-item li h4 {
	font-size: 12px;
	font-weight: normal;
	color: #999;
}

.task-item li p {
	margin-top: 5px;
}

.task-item .bottom {
	border-top: 1px solid #EBEEF5;
	text-align: right;
	padding-top: 10px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.task-add {
	display: flex;
	flex-direction: column;
	align-items: center;
	justify-content: center;
	text-align: center;
	cursor: pointer;
	color: #999;
}

.task-add:hover {
	color: #409EFF;
}

.task-add i {
	font-size: 30px;
}

.task-add p {
	font-size: 12px;
	margin-top: 20px;
}

.dark .task-item .bottom {
	border-color: var(--el-border-color-light);
}

.info-title {
	width: 100%;
	overflow: hidden;
	white-space: nowrap;
	text-overflow: ellipsis;
	cursor: pointer;
}
</style>
