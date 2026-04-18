<template>
	<el-main>
		<el-row :gutter="15">
			<el-col :xl="6" :lg="6" :md="8" :sm="12" :xs="24" v-for="item in list" :key="item.sortId">
				<el-card class="sort sort-item" shadow="hover">
					<h2>{{ item.sortName }}</h2>
					<ul>
						<li>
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
				<el-card class="sort sort-add" shadow="never" @click="add">
					<el-icon>
						<el-icon-plus/>
					</el-icon>
					<p>添加分类</p>
				</el-card>
			</el-col>
		</el-row>
	</el-main>

	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSuccess" @closed="dialog.save=false"></save-dialog>
</template>

<script>
import saveDialog from './save'
export default {
	name: 'Duty Sort Manage',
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
		this.getDutySortList();
	},
	methods: {
		async getDutySortList() {
			var res = await this.$API.office.duty.getDutySortList.get();
			this.list = res.data;
		},
		add() {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open()
			})
		},
		edit(sort) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open('edit').setData(sort)
			})
		},
		async deleteDutySort(sort) {
			const loading = this.$loading();
			var res = await this.$API.office.duty.deleteDutySort.post({sortId:sort.sortId});
			if (res.code == 200) {
				this.list.splice(this.list.findIndex(item => item.sortId === sort.sortId), 1)
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
			loading.close();
		},
		async del(sort) {
			await this.$confirm(`确认删除 ${sort.sortName} 值班分类吗？`, '提示', {
				type: 'warning',
				confirmButtonText: '删除',
				confirmButtonClass: 'el-button--danger'
			}).then(() => {
				this.deleteDutySort(sort);
			}).catch(() => {
				//取消
			})
		},
		//本地更新数据
		handleSuccess() {
			this.getDutySortList();
		}
	}
}
</script>

<style scoped>
.sort {
	height: 150px;
}

.sort-item h2 {
	font-size: 15px;
	color: #3c4a54;
	padding-bottom: 15px;
}

.sort-item li {
	list-style-type: none;
	margin-bottom: 10px;
}

.sort-item li h4 {
	font-size: 12px;
	font-weight: normal;
	color: #999;
}

.sort-item li p {
	margin-top: 5px;
}

.sort-item .bottom {
	border-top: 1px solid #EBEEF5;
	text-align: right;
	padding-top: 10px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.sort-add {
	display: flex;
	flex-direction: column;
	align-items: center;
	justify-content: center;
	text-align: center;
	cursor: pointer;
	color: #999;
}

.sort-add:hover {
	color: #409EFF;
}

.sort-add i {
	font-size: 30px;
}

.sort-add p {
	font-size: 12px;
	margin-top: 20px;
}

.dark .sort-item .bottom {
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
