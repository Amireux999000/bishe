<template>
	<div style="max-height: 150px;overflow: auto" v-show="!isNotShowBtn">
		<div v-for="item in this.selectedUserList" :key="item.userId" style="display: inline-block;">
			<el-tag style="margin-right: 10px;">{{ item.userName }}
				<el-icon color="#409EFF">
					<el-icon-close @click="removeUser(item.userId)"/>
				</el-icon>
			</el-tag>
		</div>
	</div>
	<el-button v-show="!isNotShowBtn" type="primary" icon="sc-icon-user" @click="selectOrgUser" style="margin-left: 10px">选人员</el-button>
	<el-dialog :title="`Hr人员选择【`+(this.mode?'多选':'单选')+`】`" v-model="visible" style="width: 640px !important;" destroy-on-close @closed="closeDialog">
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
							<el-tree ref="group" class="menu" node-key="deptId" :data="group" :props="groupsProps" :current-node-key="''" :highlight-current="true" :expand-on-click-node="false" :filter-node-method="groupFilterNode" @node-click="groupClick"></el-tree>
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
					<template v-for="(item,index) in this.userList" :key="item.userId">
						<el-row :gutter="24" style="margin:1px 5px 1px 5px;cursor: pointer;background-color: #fafafa;" @click="selectEl(item,index)">
							<el-col :span="4" style="font-size: 18px;font-weight: 600;line-height: 32px">
								<el-icon v-if="item.sex=='1'" color="#409EFF">
									<el-icon-user-filled/>
								</el-icon>
								<el-icon v-else color="#F56C6C">
									<el-icon-user-filled/>
								</el-icon>
							</el-col>
							<el-col :span="18" class="omit" :title="item.userName">{{ item.userName }}</el-col>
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
						<template v-for="(uitem,uindex) in this.selectedUserList" :key="uitem.userId">
							<el-row :gutter="24" style="margin:1px 5px 1px 5px;cursor: pointer;background-color:#fafafa;" @click="unSelectEl(uitem,uindex)">
								<el-col :span="4" style="font-size: 18px;font-weight: 600;line-height: 32px">
									<el-icon v-if="uitem.sex=='1'" color="#409EFF">
										<el-icon-user-filled/>
									</el-icon>
									<el-icon v-else color="#F56C6C">
										<el-icon-user-filled/>
									</el-icon>
								</el-col>
								<el-col :span="16" class="omit" :title="uitem.userName">{{ uitem.userName }}</el-col>
								<el-col :span="4" style="font-size: 18px;font-weight: 600;line-height: 32px">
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
			<el-button @click="selectAllUser" v-if="this.mode && !this.hideAllBtn" type="success">全体人员</el-button>
			<el-button @click="closeSelect">取 消</el-button>
			<el-button type="primary" :loading="isSaveing" @click="selectOk">确 定</el-button>
		</template>
	</el-dialog>
</template>

<script>
export default {
	emits: ['success', 'closed'],
	props: {
		hideAllBtn:{type:Boolean},
		resType:{type:String},//1:返回姓名，同时不过行初始化
		userId: {type: String},
		mode: {type: Boolean},
		isNotShowBtn: Object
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
		userId()
		{
			if(this.resType!='1')
			{
				this.initSelectDialog();
			}
		}
	},
	mounted() {
		if(this.resType!='1')
		{
			this.initSelectDialog();
		}
	},
	methods: {
		selectEl(item, index) {
			if (this.mode) {
				var obj = false;
				this.selectedUserList.find((sitem) => {
					if (sitem.userId === item.userId || sitem.userId === "@all") {
						obj = true;
					}
				});
				if (!obj) {
					this.selectedUserList.push(item);
					this.userList.splice(index, 1);
				} else {
					this.$alert("不可重复选择！", "提示", {type: 'error'})
				}
			} else {
				if (this.selectedUserList.length > 0) {
					this.$alert("单选模式不可多选！", "提示", {type: 'error'})
				} else {
					this.userList.splice(index, 1);
					this.selectedUserList.push(item);
				}
			}
		},
		unSelectEl(uitem, uindex) {
			var obj = false;
			this.userList.find((item) => {
				if (item.userId === uitem.userId) {
					obj = true;
				}
			});
			this.selectedUserList.splice(uindex, 1);
			if (!obj) {
				if (uitem.userId != "@all") {
					this.userList.push(uitem);
				}
			}
		},
		selectAllUser() {
			this.userList = [];
			this.selectedUserList = [{userId: '@all', userName: '全体人员'}];
			this.backUserList = this.selectedUserList;
			this.visible = false;
			if(this.resType=="1")
			{
				this.$emit('update:userId',"全体人员")
			}else
			{
				this.$emit('update:userId', '@all')
			}
		},
		selectQx() {
			if (this.mode) {
				var isAll = false;
				this.selectedUserList.forEach(item => {
					if (item.userId === "@all") {
						isAll = true;
						return;
					}
				})
				if (isAll) {
					this.$alert("已是全体,不可全选！", "提示", {type: 'error'})
				} else {
					if (this.selectedUserList.length == 0) {
						this.selectedUserList = this.userList;
					} else {
						this.userList.forEach(element => {
							var flag = false;
							this.selectedUserList.forEach(item => {
								if (element.userId === item.userId) {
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
				}
			} else {
				if (this.userList.length > 1 || this.selectedUserList.length == 1) {
					this.$alert("单选模式不可多选！", "提示", {type: 'error'})
				} else {
					if (this.userList.length > 0) {
						this.selectedUserList = this.userList;
						this.userList = [];
					}
				}
			}
		},
		selectFx() {
			this.selectedUserList.forEach(item => {
				if (!this.userList.includes(item)) {
					this.userList.push(item);
				}
			})
			this.selectedUserList = [];
		},
		async getDeptGroup() {
			this.showGrouploading = true;
			let res = await this.$API.hr.hrDepartment.getHrDepartmentTree.get();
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
			var params = {
				deptId: data.deptId
			}
			var res = await this.$API.hr.hrUser.getHrUserListByDeptIdForSelect.get(params);
			if (res.code == 200) {
				var tepmArr = [];
				res.data.forEach(item => {
					var obj = false;
					this.selectedUserList.find((sitem) => {
						if (sitem.userId === item.userId || sitem.userId === "@all") {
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
				keyword: this.search.keyword
			}
			var res = await this.$API.hr.hrUser.getHrUserListByDeptIdForSelect.get(params);
			if (res.code == 200) {
				this.userList = res.data;
			}
		},
		selectOk() {
			this.visible = false;
			this.backUserList = this.selectedUserList;
			var resArr = [];
			var strArr=[];
			this.backUserList.forEach(item => {
				resArr.push(item.userId)
				strArr.push(item.userName);
			})
			if(this.resType=="1")
			{
				this.$emit('update:userId', strArr.join(","))
			}else
			{
				this.$emit('update:userId', resArr.join(","))
			}
			this.$emit('success');
		},
		async initSelectDialog() {
			if (this.userId != ""&&this.userId!=null&&this.userId!=undefined){
				var res = await this.$API.hr.hrUser.getHrUserListByUserIds.get({userIds: this.userId});
				if (res.code == 200) {
					this.selectedUserList = res.data;
					this.backUserList = [];
					this.selectedUserList.forEach(item => {
						this.backUserList.push(item);
					})
				}
			}else {
				this.selectedUserList=[];
				this.backUserList = [];
			}
		},
		removeUser(userId) {
			for (var i = 0; i < this.selectedUserList.length; i++) {
				if (this.selectedUserList[i].userId == userId) {
					this.selectedUserList.splice(i, 1);
				}
			}
			let resArr = [];
			let strArr = [];
			this.selectedUserList.forEach(item => {
				resArr.push(item.userId);
				strArr.push(item.userName);
			})
			if(this.resType=="1")
			{
				this.$emit('update:userId', strArr.join(","))
			}else
			{
				this.$emit('update:userId', resArr.join(","))
			}
		},
		selectOrgUser() {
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
