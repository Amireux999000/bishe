<template>
	<div style="max-height: 150px;overflow: auto" v-show="!isNotShowBtn">
		<div v-for="item in this.selectedUserList" :key="item.accountId" style="display: inline-block;">
			<el-tag style="margin-right: 10px;">{{ item.userName }}
				<el-icon color="#409EFF">
					<el-icon-close @click="removeUser(item.accountId)"/>
				</el-icon>
			</el-tag>
		</div>
	</div>
	<el-button v-show="!isNotShowBtn" type="primary" icon="sc-icon-user" @click="selectOrgUser" style="margin-left: 10px">选人员</el-button>
	<el-dialog :title="`人员选择【`+(this.mode?'多选':'单选')+`】`" v-model="visible" style="width: 640px !important;" destroy-on-close @closed="closeDialog">
		<div class="right-panel-search" style="margin-top: -20px">
			<el-input placeholder="账号 / 姓名 / 拼音" v-model="this.search.keyword" clearable></el-input>
			<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
			<el-button type="primary" icon="sc-icon-user" @click="getUserGroupListByAccountId"></el-button>
		</div>
		<el-container>
			<el-aside width="200px" v-loading="showGrouploading">
				<el-container>
					<el-header>
						<el-input placeholder="筛选部门" v-model="groupFilterText" clearable></el-input>
					</el-header>
					<el-scrollbar style="height: 300px;">
						<el-main class="nopadding" v-if="isGroup==false">
							<el-tree ref="group" class="menu" node-key="deptId" :data="group" :props="groupsProps" :current-node-key="''" :highlight-current="true" :expand-on-click-node="false" :filter-node-method="groupFilterNode" @node-click="groupClick"></el-tree>
						</el-main>
						<el-main class="nopadding" v-if="isGroup==true">
							<div v-for="item in groupList" :key="item.groupId" style="display: flex;cursor: pointer;margin: 10px" @click="getUserByGroup(item)">{{item.groupTitle}}</div>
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
						<template v-for="(uitem,uindex) in this.selectedUserList" :key="uitem.accountId">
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
		accountId: {type: String},
		mode: {type: Boolean},
		tempOrgId:{type:String},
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
			isGroup:false,
			groupList:[],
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
		accountId()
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
		async getUserGroupListByAccountId(){
			let res = await this.$API.system.userGroup.getUserGroupListByAccountId.get();
			this.isGroup = true;
			if(res.code==200)
			{
				this.groupList = res.data;
			}
		},
		selectEl(item, index) {
			if (this.mode) {
				var obj = false;
				this.selectedUserList.find((sitem) => {
					if (sitem.accountId === item.accountId || sitem.accountId === "@all") {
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
				if (item.accountId === uitem.accountId) {
					obj = true;
				}
			});
			this.selectedUserList.splice(uindex, 1);
			if (!obj) {
				if (uitem.accountId != "@all") {
					this.userList.push(uitem);
				}
			}
		},
		selectAllUser() {
			this.userList = [];
			this.selectedUserList = [{accountId: '@all', userName: '全体人员'}];
			this.backUserList = this.selectedUserList;
			this.visible = false;
			if(this.resType=="1")
			{
				this.$emit('update:accountId',"全体人员")
			}else
			{
				this.$emit('update:accountId', '@all')
			}
		},
		selectQx() {
			if (this.mode) {
				var isAll = false;
				this.selectedUserList.forEach(item => {
					if (item.accountId === "@all") {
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
			let res;
			if(this.tempOrgId==undefined||this.tempOrgId==''||this.tempOrgId=='0')
			{
				res = await this.$API.system.unitDept.list.get();
			}else {
				res = await this.$API.system.tempOrg.getTempDeptList.get({tempOrgId:this.tempOrgId});
			}
			this.showGrouploading = false;
			this.group = res.data;
		},
		async getUserByGroup(item)
		{
			var res = await this.$API.system.userGroup.getUserListByGroup.get({groupId:item.groupId});
			if (res.code == 200) {
				this.userList = res.data;
			}
		},
		//树过滤
		groupFilterNode(value, data) {
			if (!value) return true;
			return data.deptName.indexOf(value) !== -1;
		},
		//树点击事件
		async groupClick(data) {
			var res;
			if(this.tempOrgId==undefined||this.tempOrgId==''||this.tempOrgId=='0') {
				res = await this.$API.system.user.getUserListByDeptIdForSelect.get({deptId: data.deptId});
			}else{
				res = await this.$API.system.tempOrg.getUserListByTempDeptIdForSelect.get({deptId: data.deptId,tempOrgId:this.tempOrgId});
			}
			if (res.code == 200) {
				var tepmArr = [];
				res.data.forEach(item => {
					var obj = false;
					this.selectedUserList.find((sitem) => {
						if (sitem.accountId === item.accountId || sitem.accountId === "@all") {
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
			this.isGroup=false;
			if(this.search.keyword==""||this.search.keyword==null)
			{
				//this.$alert("查询关键词不能为空！", "提示", {type: 'error'});
				return false;
			}else {
				var res;
				if(this.tempOrgId==undefined||this.tempOrgId==''||this.tempOrgId=='0') {
					res = await this.$API.system.user.getUserListByDeptIdForSelect.get({keyword: this.search.keyword});
				}else{
					res = await this.$API.system.tempOrg.getUserListByTempDeptIdForSelect.get({keyword: this.search.keyword,tempOrgId:this.tempOrgId});
				}
				if (res.code == 200) {
					this.userList = res.data;
				}
			}
		},
		selectOk() {
			this.visible = false;
			this.backUserList = this.selectedUserList;
			var resArr = [];
			var strArr=[];
			this.backUserList.forEach(item => {
				resArr.push(item.accountId)
				strArr.push(item.userName);
			})
			if(this.resType=="1")
			{
				this.$emit('update:accountId', strArr.join(","))
			}else
			{
				this.$emit('update:accountId', resArr.join(","))
			}
			this.$emit('success',this.selectedUserList);
		},
		async initSelectDialog() {
			if (this.accountId != ""&&this.accountId!=null&&this.accountId!=undefined){
				var res = await this.$API.system.user.getUserListByAccountIds.get({accountIds: this.accountId});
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
		removeUser(accountId) {
			for (var i = 0; i < this.selectedUserList.length; i++) {
				if (this.selectedUserList[i].accountId == accountId) {
					this.selectedUserList.splice(i, 1);
				}
			}
			let resArr = [];
			let strArr = [];
			this.selectedUserList.forEach(item => {
				resArr.push(item.accountId);
				strArr.push(item.userName);
			})
			if(this.resType=="1")
			{
				this.$emit('update:accountId', strArr.join(","))
			}else
			{
				this.$emit('update:accountId', resArr.join(","))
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
