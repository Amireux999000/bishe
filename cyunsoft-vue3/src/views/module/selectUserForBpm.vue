<template>
	<div style="max-height: 150px;overflow: auto" v-show="!isNotShowBtn">
		<div v-for="item in this.selectedUserList" :key="item.accountId" style="display: inline-block;">
			<el-tag style="margin-right: 10px;">{{ item.userName }}
				<el-icon color="#409EFF" v-if="changeUser=='1'">
					<el-icon-close @click="removeUser(item.accountId)"/>
				</el-icon>
			</el-tag>
		</div>
	</div>
	<el-button v-show="!isNotShowBtn && changeUser=='1'" type="primary" icon="sc-icon-user" @click="selectOrgUser" style="margin-left: 10px">选择</el-button>
	<el-dialog :title="`人员选择【`+(this.mode?'经办':'主办')+`人员】`" v-model="visible" style="width: 640px !important;" destroy-on-close @closed="closeDialog">
		<div class="right-panel-search" style="margin-top: -20px">
			<el-input placeholder="账号 / 姓名 / 拼音" v-model="this.search.keyword" clearable></el-input>
			<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
		</div>
		<el-container>
			<el-aside width="200px" v-loading="showGrouploading">
				<el-container>
					<el-header>
						<el-input placeholder="筛选部门" v-model="groupFilterText" clearable></el-input>
					</el-header>
					<el-scrollbar style="height: 300px;">
						<el-main class="nopadding">
							<el-tree ref="group" class="menu" node-key="deptId" :data="group" :props="groupsProps" :current-node-key="''" :highlight-current="true" :expand-on-click-node="false"
									 :filter-node-method="groupFilterNode" @node-click="groupClick"></el-tree>
						</el-main>
					</el-scrollbar>
				</el-container>
			</el-aside>
			<el-container width="200px">
				<el-header>
					备选
					<el-button size="mini" type="danger" @click="selectQx">全选</el-button>
				</el-header>
				<el-scrollbar style="height: 300px;">
					<template v-for="(item,index) in this.userList" :key="item.accountId">
						<el-row :gutter="24" style="margin:1px 5px 1px 5px;cursor: pointer;background-color: #fafafa;;height: 30px;line-height: 30px" @click="selectEl(item,index)">
							<el-col :span="6" style="font-size: 18px;font-weight: 600;line-height: 32px">
								<el-icon v-if="item.sex=='1'" color="#409EFF">
									<el-icon-user-filled/>
								</el-icon>
								<el-icon v-else color="#F56C6C">
									<el-icon-user-filled/>
								</el-icon>
							</el-col>
							<el-col :span="18" class="omit">{{ item.userName }}</el-col>
						</el-row>
					</template>
				</el-scrollbar>
			</el-container>
			<el-aside width="200px">
				<el-container>
					<el-header>
						已选
						<el-button size="mini" type="danger" @click="selectFx">反选</el-button>
					</el-header>
					<el-scrollbar style="height: 300px;">
						<template v-for="(uitem,uindex) in this.selectedUserList" :key="uitem.accountId">
							<el-row :gutter="24" style="margin:1px 5px 1px 5px;cursor: pointer;background-color:#fafafa;height: 30px;line-height: 30px" @click="unSelectEl(uitem,uindex)">
								<el-col :span="6" style="font-size: 18px;font-weight: 600;line-height: 32px">
									<el-icon v-if="uitem.sex=='1'" color="#409EFF">
										<el-icon-user-filled/>
									</el-icon>
									<el-icon v-else color="#F56C6C">
										<el-icon-user-filled/>
									</el-icon>
								</el-col>
								<el-col :span="12" class="omit">{{ uitem.userName }}</el-col>
								<el-col :span="6" style="font-size: 18px;font-weight: 600;line-height: 32px">
									<el-icon color="#409EFF">
										<el-icon-check/>
									</el-icon>
								</el-col>
							</el-row>
						</template>
					</el-scrollbar>
				</el-container>
			</el-aside>
		</el-container>
		<template #footer>
			<el-button @click="closeSelect">取 消</el-button>
			<el-button type="primary" :loading="isSaveing" @click="selectOk()">确 定</el-button>
		</template>
	</el-dialog>
</template>

<script>
export default {
	emits: ['success', 'closed'],
	props: {
		accountId: {type: String},
		mode: {type: Boolean},
		tempOrgId: {type: String},
		stepId: {type: String},
		isNotShowBtn: {type: Boolean},
		changeUser: {type: Object},
		resType:{type:String},
	},
	data() {
		return {
			visible: false,
			isSaveing: false,
			isSelectAll: false,
			dialog: {
				isShow: false
			},
			showGrouploading: false,
			groupFilterText: '',
			group: [],
			groupsProps: {
				label: "deptName",
				value: "deptId"
			},
			search: {
				keyword: null
			},
			userList: [],
			selectedUserList: [],
			backUserList: [],
		}
	},
	watch: {
		groupFilterText(val) {
			this.$refs.group.filter(val);
		},
		accountId() {
			this.initSelectDialog();

		}
	},
	mounted() {
		this.initSelectDialog();
	},
	methods: {
		selectEl(item, index) {
			if (this.mode) {
				var obj = false;
				this.selectedUserList.find((sitem) => {
					if (sitem.accountId === item.accountId) {
						obj = true;
					}
				});
				if (!obj) {
					this.selectedUserList.push(item);
					this.userList.splice(index, 1);
				} else {
					this.$alert("不可重复选择！", "提示", {type: 'error'})
				}
			} else{
				if (this.selectedUserList.length > 0) {
					this.$alert("主办人员不可多选！", "提示", {type: 'error'})
				} else {
					this.userList.splice(index, 1);
					this.selectedUserList.push(item);
				}
			}
		},
		unSelectEl(uitem, uindex) {
			var obj = false;
			this.userList.find((item) => {
				if (item.accountId === uitem.accountId) {
					obj = true;
				}
			});
			this.selectedUserList.splice(uindex, 1);
			if (!obj) {
				this.userList.push(uitem);
			}
		},
		selectQx() {
			if (this.mode) {
				if (this.selectedUserList.length == 0) {
					this.selectedUserList = this.userList;
				} else {
					this.userList.forEach(element => {
						var flag = false;
						this.selectedUserList.forEach(item => {
							if (element.accountId === item.accountId) {
								flag = true;
								return;
							}
						})
						if (!flag) {
							this.selectedUserList.push(element);
						}
					});
				}
				this.userList = [];
			} else {
				if (this.userList.length > 1 || this.selectedUserList.length == 1) {
					this.$alert("主办人员不可多选！", "提示", {type: 'error'})
				} else {
					if (this.userList.length > 0) {
						this.selectedUserList = this.userList;
						this.userList = [];
					}
				}
			}
		},
		selectFx() {
			if (this.selectedUserList.length > 0) {
				this.userList = this.selectedUserList
				this.selectedUserList = [];
			}
		},
		async getDeptGroup() {
			this.showGrouploading = true;
			var res = await this.$API.bpm.bpmStep.getBpmOpUserDeptTree.get({tempOrgId: this.tempOrgId, stepId: this.stepId});
			this.showGrouploading = false;
			this.group = res.data;
		},
		//树过滤
		groupFilterNode(value, data) {
			if (!value) return true;
			return data.deptName.indexOf(value) !== -1;
		},
		//树点击事件
		async groupClick(data) {
			var res = await this.$API.bpm.bpmStep.getBpmOpUseByStep.get({tempOrgId: this.tempOrgId, deptId: data.deptId, stepId: this.stepId});
			if (res.code == 200) {
				var tepmArr = [];
				res.data.forEach(item => {
					var obj = false;
					this.selectedUserList.find((sitem) => {
						if (sitem.accountId === item.accountId) {
							obj = true;
						}
					});
					if (!obj) {
						tepmArr.push(item)
					}
				})
				this.userList = tepmArr;
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//搜索
		async upsearch() {
			var params = {
				stepId: this.stepId,
				tempOrgId: this.tempOrgId,
				keyword: this.search.keyword
			}
			var res = await this.$API.bpm.bpmStep.getSearchUserByStep.get(params);
			if (res.code == 200) {
				this.userList = res.data;
			}
		},
		selectOk() {
			this.visible = false;
			this.backUserList = this.selectedUserList;
			if(this.resType=='1')
			{
				this.$emit('success',this.backUserList);
			}else {
				var resArr = [];
				this.backUserList.forEach(item => {
					resArr.push(item.accountId)
				})
				this.$emit('update:accountId', resArr.join(","))
				this.$emit('success');
			}
		},
		async initSelectDialog() {
			if (this.accountId != "" && this.accountId != null && this.accountId != undefined) {
				var params = {stepId: this.stepId, accountIds: this.accountId}
				let res = await this.$API.bpm.bpmStep.initBpmStepUserByIds.get(params);
				if (res.code == 200) {
					this.selectedUserList = res.data;
					this.backUserList = [];
					this.selectedUserList.forEach(item => {
						this.backUserList.push(item);
					})
				}
			}
		},
		removeUser(accountId) {
			for (var i = 0; i < this.selectedUserList.length; i++) {
				if (this.selectedUserList[i].accountId == accountId) {
					this.selectedUserList.splice(i, 1);
				}
			}
			var resArr = [];
			this.selectedUserList.forEach(item => {
				resArr.push(item.accountId)
			})
			this.$emit('update:accountId', resArr.join(","))
		},
		selectOrgUser() {
			this.selectedUserList=[];
			this.getDeptGroup();
			this.userList = [];
			this.backUserList = [];
			this.selectedUserList.forEach(item => {
				this.backUserList.push(item);
			})
			this.dialog.isShow = true
			this.$nextTick(() => {
				this.visible = true;
				return this
			})
		},
		closeSelect() {
			this.selectedUserList = this.backUserList;
			this.visible = false
		},
		closeDialog() {
			this.selectedUserList = this.backUserList;
			this.$emit('closed')
		}
	}
}
</script>
<style>
.omit {
	font-size: 14px;
	font-weight: 600;
	width: 300px;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
}
</style>
