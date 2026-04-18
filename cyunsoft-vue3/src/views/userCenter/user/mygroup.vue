<template>
	<el-main>
		<el-row :gutter="15">
			<el-col :xl="6" :lg="6" :md="8" :sm="12" :xs="24" v-for="item in list" :key="item.groupId">
				<el-card class="task task-item" shadow="hover">
					<h2>{{ item.groupTitle }}</h2>
					<ul style="height: 130px">
						<li>
							<h4>分组成员</h4>
							<p class="info-title" :title="item.groupUserNames">{{ item.groupUserNames }}</p>
						</li>
						<li>
							<h4>备注说明</h4>
							<div class="info-title" :title="item.remark">{{ item.remark }}</div>
						</li>
					</ul>
					<div class="bottom">
						<div class="state">
							<el-tag v-if="item.status=='1'" size="small">启用</el-tag>
							<el-tag v-if="item.status!='1'" size="small" type="info">停用</el-tag>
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
					<p>添加分组</p>
				</el-card>
			</el-col>
		</el-row>
	</el-main>

	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSuccess" @closed="dialog.save=false"></save-dialog>
</template>

<script>
import saveDialog from './save'
export default {
	name: 'User Groups Manage',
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
		this.getUserGroupListForManage();
	},
	methods: {
		async getUserGroupListForManage() {
			var res = await this.$API.system.userGroup.getUserGroupListForManage.get();
			this.list = res.data;
		},
		add() {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open()
			})
		},
		edit(item) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open('edit').setData(item)
			})
		},
		async deleteUserGroup(item) {
			const loading = this.$loading();
			var res = await this.$API.system.userGroup.deleteUserGroup.post({groupId:item.groupId});
			if (res.code == 200) {
				this.list.splice(this.list.findIndex(item => item.groupId === item.groupId), 1)
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
			loading.close();
		},
		async del(item) {
			await this.$confirm(`确认删除 ${item.groupTitle} 用户分组吗？`, '提示', {
				type: 'warning',
				confirmButtonText: '删除',
				confirmButtonClass: 'el-button--danger'
			}).then(() => {
				this.deleteUserGroup(item);
			}).catch(() => {
				//取消
			})
		},
		//本地更新数据
		handleSuccess(data, mode) {
			if (mode == 'add') {
				this.list.push(data)
			} else if (mode == 'edit') {
				this.list.filter(item => item.groupId === data.groupId).forEach(item => {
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
