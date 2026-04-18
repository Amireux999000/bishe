<template>
	<div class="user-bar">
		<div class="panel-item hidden-sm-and-down" @click="search">
			<el-icon><el-icon-search /></el-icon>
		</div>
		<div class="screen panel-item hidden-sm-and-down" @click="screen">
			<el-icon><el-icon-full-screen /></el-icon>
		</div>
		<div class="tasks panel-item" @click="tasks">
			<el-icon><el-icon-sort /></el-icon>
		</div>
		<div class="msg panel-item" @click="showMsg">
			<el-badge :hidden="msgList.length==0" :value="msgList.length" class="badge" type="danger">
				<el-icon><el-icon-chat-dot-round /></el-icon>
			</el-badge>
			<el-drawer title="新消息" v-model="msg" :size="400" append-to-body destroy-on-close>
				<el-container>
					<el-main class="nopadding">
						<el-scrollbar>
							<ul class="msg-list">
								<li v-for="item in msgList" v-bind:key="item.id" @click="showDetail(item)" style="cursor: pointer;">
									<a target="_blank">
										<div class="msg-list__icon">
											<el-badge is-dot type="danger">
												<el-avatar :size="40" :src="item.avatar"></el-avatar>
											</el-badge>
										</div>
										<div class="msg-list__main">
											<h2>{{item.smsTitle}}</h2>
											<p>{{item.smsContent}}</p>
										</div>
										<div class="msg-list__time">
											<p>{{item.smsSendTime}}</p>
										</div>
									</a>
									<div v-if="item.view=='FILE_MAP'" style="margin:0px 10px 10px 10px;text-align: right;">
										<attach-menu :attachIds="item.attachId" :roleFlag="1" :preview="true" @success="setFileMapReadStatus(item)"></attach-menu>
									</div>
								</li>
								<el-empty v-if="msgList.length==0" description="暂无新消息" :image-size="100"></el-empty>
							</ul>
						</el-scrollbar>
					</el-main>
					<el-footer style="text-align: center;">
						<el-button type="primary" @click="getNoReadSms">消息中心</el-button>
						<el-button @click="markRead">全部已读</el-button>
					</el-footer>
				</el-container>
			</el-drawer>
		</div>
		<el-dropdown class="user panel-item" trigger="click" @command="handleUser">
			<div class="user-avatar">
				<el-avatar :size="30" :src="this.avatar"></el-avatar>
				<label>{{ (byName==undefined||byName=='')?userName:byName }}</label>
				<el-icon class="el-icon--right"><el-icon-arrow-down /></el-icon>
			</div>
			<template #dropdown>
				<el-dropdown-menu>
					<el-dropdown-item command="uc">帐号信息</el-dropdown-item>
					<el-dropdown-item command="clearCache">清除缓存</el-dropdown-item>
					<el-dropdown-item divided command="logOut">退出登录</el-dropdown-item>
				</el-dropdown-menu>
			</template>
		</el-dropdown>
	</div>
	<audio ref="audio" class="aud" controls="controls" style="display: none;"></audio>
	<el-dialog v-model="searchVisible" :width="700"  title="菜单搜索" custom-class="drawerBG" center destroy-on-close>
		<search @success="searchVisible=false"></search>
	</el-dialog>

	<el-drawer v-model="tasksVisible" :size="450"  title="组织机构" custom-class="drawerBG" destroy-on-close>
		<orgUserList></orgUserList>
	</el-drawer>
	<newsDetails v-if="dialog.newsDetails" ref="newsDialog" @closed="dialog.newsDetails=false"></newsDetails>
	<noticeDetails v-if="dialog.noticeDetails" ref="noticeDialog" @closed="dialog.noticeDetails=false"></noticeDetails>
	<emailDetails v-if="dialog.emailDetails" ref="emailDialog" @closed="dialog.emailDetails=false"></emailDetails>
	<diaryDetails v-if="dialog.diaryDetails" ref="diaryDialog" @closed="dialog.diaryDetails=false"></diaryDetails>
	<workPlanDetails v-if="dialog.workPlanDetails" ref="workPlanDialog" @closed="dialog.workPlanDetails=false"></workPlanDetails>
	<meetingDetails v-if="dialog.meetingDetails" ref="meetingDialog" @closed="dialog.meetingDetails=false"></meetingDetails>
	<upDataDetails v-if="dialog.upDataDetails" ref="upDataDialog" @closed="dialog.upDataDetails=false"></upDataDetails>
	<voteDetails v-if="dialog.voteDetails" ref="voteDialog" @closed="dialog.voteDetails=false"></voteDetails>
	<leadActDetails v-if="dialog.leadActDetails" ref="leadActDialog" @closed="dialog.leadActDetails=false"></leadActDetails>
	<gantt-details v-if="dialog.ganttDetails" ref="ganttDialog" @closed="dialog.ganttDetails=false"></gantt-details>
	<knowledgeDetails v-if="dialog.knowledgeDetails" ref="knowledgeDialog" @closed="dialog.knowledgeDetails=false"></knowledgeDetails>
	<examDetails v-if="dialog.examDetails" ref="examDialog" @closed="dialog.examDetails=false"></examDetails>
	<supervisionDetails v-if="dialog.supervisionDetails" ref="supervisionDialog" @closed="dialog.supervisionDetails=false"></supervisionDetails>
	<kpiPlanDetails v-if="dialog.kpiPlanDetails" ref="kpiPlanDialog" @closed="dialog.kpiPlanDetails=false"></kpiPlanDetails>
	<salaryDetails v-if="dialog.salaryDetails" ref="salaryDialog" @closed="dialog.salaryDetails=false"></salaryDetails>
	<delegateDetails v-if="dialog.delegateDetails" ref="delegateDialog" @closed="dialog.delegateDetails=false"></delegateDetails>
	<dutyDetails v-if="dialog.dutyDetails" ref="dutyDialog" @closed="dialog.dutyDetails=false"></dutyDetails>
</template>
<script>
	import search from './search.vue'
	import orgUserList from './orguserlist.vue'
	import newsDetails from "@/views/info/news/newsDetails";
	import noticeDetails from "@/views/info/notice/noticeDetails";
	import emailDetails from "@/views/email/emailDetails";
	import diaryDetails from "@/views/office/workdiary/details";
	import workPlanDetails from "@/views/office/workplan/workPlanDetails";
	import meetingDetails from "@/views/office/meeting/meetingDetails";
	import upDataDetails from "@/views/info/updata/details";
	import voteDetails from "@/views/info/vote/votedialog";
	import leadActDetails from "@/views/info/leaderactivity/leadActDetails";
	import ganttDetails from '@/views/office/task/gantt/index'
	import knowledgeDetails from '@/views/file/knowledge/init/detailsKnowledge';
	import examDetails from '@/views/office/exam/myexam/examdetails';
	import supervisionDetails from "@/views/supervision/enter/details";
	import kpiPlanDetails from "@/views/hr/kpi/plan/details";
	import salaryDetails from "@/views/hr/salary/create/details";
	import dutyDetails from "@/views/office/duty/create/details";
	import AttachMenu from '@/views/module/attachMenu'
	export default {
		components: {
			AttachMenu,
			search,
			orgUserList,
			newsDetails,
			noticeDetails,
			emailDetails,
			diaryDetails,
			workPlanDetails,
			meetingDetails,
			upDataDetails,
			voteDetails,
			leadActDetails,
			ganttDetails,
			knowledgeDetails,
			supervisionDetails,
			examDetails,
			kpiPlanDetails,
			salaryDetails,
			dutyDetails
		},
		data(){
			return {
				mp3url:'',
				dialog: {
					newsDetails:false,
					noticeDetails:false,
					emailDetails:false,
					diaryDetails:false,
					workPlanDetails:false,
					meetingDetails:false,
					upDataDetails:false,
					leadActDetails:false,
					ganttDetails:false,
					knowledgeDetails:false,
					supervisionDetails:false,
					examDetails:false,
					kpiPlanDetails:false,
					salaryDetails:false,
					dutyDetails:false
				},
				userName: "",
				byName:"",
				avatar: this.$TOOL.data.get("USER_INFO").avatar,
				searchVisible: false,
				tasksVisible: false,
				msg: false,
				userNameF:"",
				msgAudio:'0',
				msgTip:'0',
				msgList: [],
				timer:null
			}
		},
		created() {
			let userInfo = this.$TOOL.data.get("USER_INFO");
			this.userName = userInfo.userName;
			this.byName = userInfo.byName;
			this.userNameF = this.userName.substring(0,1);
			this.msgAudio = userInfo.msgAudio;
			this.msgTip = userInfo.msgTip;
			clearInterval(this.timer)
			this.timer = null;
		},
		beforeUnmount() {
			clearInterval(this.timer);
			this.timer = null
		},
		mounted() {
			this.getNoReadSms();
			this.setTimer();
			let music1 = new Audio();
			music1 = require("@/assets/audio/info.mp3");
			this.$refs.audio.src = music1;
		},
		methods: {
			async showDetail(item)
			{
				let smsIdArr=[item.smsId];
				var res = await this.$API.system.sms.setReadStatusSmsByIds.post({ids:smsIdArr});
				if (res.code == 200) {
					this.getNoReadSms();
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
				if(item.view=='NEWS')
				{
					this.dialog.newsDetails = true
					this.$nextTick(() => {
						this.$refs.newsDialog.open().getMyNewsById(item.recordId)
					})
				}else if(item.view=='NOTICE')
				{
					this.dialog.noticeDetails = true
					this.$nextTick(() => {
						this.$refs.noticeDialog.open().getMyNoticeById(item.recordId)
					})
				}else if(item.view=='EMAIL')
				{
					this.dialog.emailDetails = true
					this.$nextTick(() => {
						this.$refs.emailDialog.open().getMyEmailById(item.recordId)
					})
				}else if(item.view=='DIARY')
				{
					this.dialog.diaryDetails = true
					this.$nextTick(() => {
						this.$refs.diaryDialog.open().getMyDiaryById(item.recordId)
					})
				}else if(item.view=='WORK_PLAN')
				{
					this.dialog.workPlanDetails = true
					this.$nextTick(() => {
						this.$refs.workPlanDialog.open().getMyWorkPlanById(item.recordId)
					})
				}else if(item.view=="MEETING")
				{
					this.dialog.meetingDetails = true
					this.$nextTick(() => {
						this.$refs.meetingDialog.open().getMyMeetingById(item.recordId)
					})
				}else if(item.view=="UPLOAD_DATA")
				{
					this.dialog.upDataDetails = true
					this.$nextTick(() => {
						this.$refs.upDataDialog.open().getDataUploadInfoById(item.recordId)
					})
				}else if(item.view=="VOTE")
				{
					this.dialog.voteDetails = true
					this.$nextTick(() => {
						this.$refs.voteDialog.open().getMyVoteById(item.recordId)
					})
				}else if(item.view=="LEADER_ACTIVITY")
				{
					this.dialog.leadActDetails = true
					this.$nextTick(() => {
						this.$refs.leadActDialog.open().getLeadActivityById(item.recordId)
					})
				}else if(item.view=="TASK")
				{
					this.dialog.ganttDetails = true
					this.$nextTick(() => {
						this.$refs.ganttDialog.open().setData({taskId:item.recordId})
					})
				}else if(item.view=="DUTY")
				{
					this.dialog.dutyDetails = true
					this.$nextTick(() => {
						this.$refs.dutyDialog.open().getDutyRecordById({recordId:item.recordId})
					})
				}else if(item.view=="KNOWLEDGE")
				{
					this.dialog.knowledgeDetails = true
					this.$nextTick(() => {
						this.$refs.knowledgeDialog.open().getMyKnowledgeById(item.recordId)
					})
				}else if(item.view=="EXAM_TEST")
				{
					this.dialog.examDetails = true
					this.$nextTick(() => {
						this.$refs.examDialog.open().getMyExamTestById(item.recordId)
					})
				}else if(item.view=="SUPERVISION")
				{
					this.dialog.supervisionDetails = true
					this.$nextTick(() => {
						this.$refs.supervisionDialog.open().getSupervisionById(item.recordId)
					})
				}else if(item.view=="HR_KPI")
				{
					this.dialog.kpiPlanDetails = true
					this.$nextTick(() => {
						this.$refs.kpiPlanDialog.open().getMyHrKpiPlanById(item.recordId)
					})
				}else if(item.view=="HR_SALARY")
				{
					this.dialog.salaryDetails = true
					this.$nextTick(() => {
						this.$refs.salaryDialog.open().getHrSalaryRecordById(item.recordId)
					})
				}else if(item.view=="BPM_APPROVED"||item.view=="BPM_CHANGE_USER")
				{
					let l = item.recordId.length/3;
					let runId = item.recordId.substring(0,l);
					let stepRunId = item.recordId.substring(l,l*2);
					let flowId = item.recordId.substring(l*2,l*3);
					this.$nextTick(() => {
						this.$router.replace({
							path: '/bpm/handle/dowork',
							query:{
								runId:runId,
								stepRunId:stepRunId,
								flowId:flowId
							}
						})
					})
				}else if(item.view=="BPM_CREATE"||item.view=="BPM_JOIN")
				{
					this.$nextTick(() => {
						this.$router.replace({
							path: '/bpm/handle/read',
							query: {
								runId: item.recordId
							}
						})
					})
				}
			},
			async getNoReadSms()
			{
				var res = await this.$API.system.sms.getNoReadSms.get();
				if (res.code == 200) {
					if(res.data){
						this.msgList = res.data;
					}
					this.showTipMsg();
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
			},
			showTipMsg()
			{
				if(this.msgTip=='1')
				{
					for(let i=0;i<(this.msgList.length>5?5:this.msgList.length);i++)
					{
						this.$notify({
							title: this.msgList[i].module,
							message: this.msgList[i].smsTitle,
							type: 'success'
						})
					}
				}
				if(this.msgAudio=='1'&&this.msgList.length>0)
				{
					this.$refs.audio.play();
				}
			},
			//个人信息
			handleUser(command) {
				if(command == "uc"){
					this.$router.push({path: '/usercenter'});
				}
				if(command == "cmd"){
					this.$router.push({path: '/cmd'});
				}
				if(command == "clearCache"){
					this.$confirm('清除缓存会将系统初始化，包括登录状态、主题、语言设置等，是否继续？','提示', {
						type: 'info',
					}).then(() => {
						const loading = this.$loading()
						this.$TOOL.data.clear()
						this.$router.replace({path: '/login'})
						setTimeout(()=>{
							loading.close()
							location.reload()
						},1000)
					}).catch(() => {
						//取消
					})
				}
				if(command == "logOut"){
					this.$confirm('确认是否退出当前用户？','提示', {
						type: 'warning',
						confirmButtonText: '退出',
						confirmButtonClass: 'el-button--danger'
					}).then(async() => {
						var res = await this.$API.system.user.logOut.post();
						if (res.code != 200) {
							this.$alert(res.message, "提示", {type: 'error'})
						}
						this.$router.replace({path: '/login'});
					}).catch(() => {
						//取消退出
					})
				}
			},
			//全屏
			screen(){
				var element = document.documentElement;
				this.$TOOL.screen(element)
			},
			//显示短消息
			showMsg(){
				this.msg = true
			},
			//标记已读
			async markRead(){
				var smsIdArr=[];
				this.msgList.forEach(item=>{
					smsIdArr.push(item.smsId);
				})
				if(smsIdArr.length==0)
				{
					this.$alert("暂无未读消息！", "提示", {type: 'info'});
					return;
				}
				var res = await this.$API.system.sms.setReadStatusSmsByIds.post({ids:smsIdArr});
				if (res.code == 200) {
					this.msgList = [];
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
			},
			//搜索
			search(){
				this.searchVisible = true
			},
			//任务
			tasks(){
				this.tasksVisible = true
			},
			async setFileMapReadStatus(item) {
				await this.$API.file.fileMap.setFileMapReadStatus.post({recordId: item.recordId});
				var smsIdArr=[];
				smsIdArr.push(item.smsId);
				var res = await this.$API.system.sms.setReadStatusSmsByIds.post({ids:smsIdArr});
				if (res.code == 200) {
					this.getNoReadSms();
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
			},
			setTimer() {
				if(this.timer == null) {
					this.timer = setInterval( () => {
						this.getNoReadSms();
					}, this.$TOOL.data.get("MSG_TIME"))
				}
			}
		}
	}
</script>

<style scoped>
	.user-bar {display: flex;align-items: center;height: 100%;}
	.user-bar .panel-item {padding: 0 10px;cursor: pointer;height: 100%;display: flex;align-items: center;}
	.user-bar .panel-item i {font-size: 16px;}
	.user-bar .panel-item:hover {background: rgba(0, 0, 0, 0.1);}
	.user-bar .user-avatar {height:49px;display: flex;align-items: center;}
	.user-bar .user-avatar label {display: inline-block;margin-left:5px;font-size: 12px;cursor:pointer;}

	.msg-list li {border-top:1px solid #eee;}
	.msg-list li a {display: flex;padding:20px;}
	.msg-list li a:hover {background: #ecf5ff;}
	.msg-list__icon {width: 40px;margin-right: 15px;}
	.msg-list__main {flex: 1;}
	.msg-list__main h2 {font-size: 15px;font-weight: normal;color: #333;}
	.msg-list__main p {font-size: 12px;color: #999;line-height: 1.8;margin-top: 10px;}
	.msg-list__time {width: 100px;text-align: right;color: #999;}

	.dark .msg-list__main h2 {color: #d0d0d0;}
	.dark .msg-list li {border-top:1px solid #363636;}
	.dark .msg-list li a:hover {background: #383838;}
</style>
