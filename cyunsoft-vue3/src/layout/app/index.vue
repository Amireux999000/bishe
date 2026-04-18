<template>
	<el-card shadow="hover" class="head-background">
		<el-row :gutter="0" class="box">
			<div class="user-info-top" style="display: inline-block">
				<el-avatar :size="70" :src="userInfo.avatar"></el-avatar>
			</div>
			<div style="margin-left: 20px;display: inline-block;">
				<h2>{{ userInfo.userName }}</h2>
				<p>{{ userInfo.deptName }}</p>
				<p>
					<el-tag effect="dark" round>{{ userInfo.userLevelName }}</el-tag>
				</p>
			</div>
			<div style="margin-left: 20px;display: inline-block;padding-top:20px;position: absolute;right: 0px;">
				<el-button type="warning" icon="el-icon-alarm-clock" circle @click="showAttendList"></el-button>
			</div>
		</el-row>
	</el-card>
	<el-main class="nopadding">
		<sc-water-mark ref="wm" :text="waterMarkContent" :subtext="waterMarkSubtext" :showWater="waterMark=='1'">
			<el-card shadow="hover" class="item-background" v-for="item in appList" :key="item.appId">
				<template v-slot:header>
					{{ item.name }}
				</template>
				<el-row :gutter="0" class="box">
					<template v-for="citem in item.children" :key="citem.appId">
						<el-col :span="6" v-if="citem.hidden!='1'" @click="openMenu(citem)">
							<div class="icon-box">
								<el-icon>
									<component :is="citem.icon"/>
								</el-icon>
								<p>{{ citem.name }}</p>
							</div>
						</el-col>
					</template>
				</el-row>
			</el-card>
	</sc-water-mark>
	<save-dialog v-if="dialog.save" ref="saveDialog" @closed="dialog.save=false"></save-dialog>
	</el-main>
</template>

<script>
import saveDialog from '@/views/app/attend/attendSave'
import config from "@/config";
import {setSystemGrey} from "@/utils/util";
export default {
	emits: ['success', 'closed'],
	components: {
		saveDialog,
	},
	data() {
		return {
			dialog: {
				save: false,
			},
			form: {
				autologin: false
			},
			sysTitle:"",
			encyCode:this.$route.query.encyCode,
			lat:this.$route.query.lat,
			lon:this.$route.query.lon,
			appList: [],
			userInfo: {},
			waterMarkContent:'',
			waterMarkSubtext:'',
			waterMark:'0',
		}
	},
	mounted() {
		this.$TOOL.data.set("lat",this.lat);
		this.$TOOL.data.set("lon",this.lon);
		this.$store.commit("SET_ismobile", true);
		this.getSysInterfaceForLogin();
		this.getAppInfo();
	},
	methods: {
		async getSysInterfaceForLogin(){
			let res = await this.$API.system.sysInterface.getSysInterfaceForLogin.get();
			if(res.code==200)
			{
				this.APP_NAME = res.data.APP_NAME;
				if(res.data.sysTitle!=undefined&&res.data.sysTitle!='')
				{
					this.sysTitle = res.data.sysTitle;
					this.$CONFIG.APP_NAME = res.data.sysTitle;
				}else {
					this.sysTitle=this.$CONFIG.APP_NAME;
				}
				this.$TOOL.data.set("APP_NAME",this.sysTitle)
				document.title = "登录 - "+this.$CONFIG.APP_NAME;
				config.APP_NAME = this.$CONFIG.APP_NAME;
				this.$TOOL.data.set("ENCRYPTION_TYPE",res.data.encryptionType);
				this.$TOOL.data.set("PUBLIC_KEY",res.data.publicKey);
				this.$TOOL.data.set("SYSTEM_GREY",res.data.systemGrey);
				let greyJson = res.data.systemGrey;
				if(greyJson.greyStatus==='1')
				{
					setSystemGrey(greyJson.greyEndTime);
				}else{
					window.localStorage.removeItem("GREY_END_TIME");
				}
			}
		},
		showAttendList(){
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open().setData({configId:this.userInfo.attend})
			})
		},
		async getAppInfo() {
			let res = await this.$API.chat.app.getAppInfo.get({encyCode: this.encyCode});
			if (res.code == 200) {
				this.$TOOL.cookie.set("TOKEN", res.data.token, {
					expires: this.form.autologin ? 24 * 60 * 60 : 0
				})
				this.$TOOL.data.set("USER_INFO", res.data.userInfo)
				this.$TOOL.data.set('APP_LANG', res.data.userInfo.language);
				this.$TOOL.data.set('APP_COLOR', res.data.userInfo.theme);
				this.$TOOL.data.set("MENU", res.data.appList)
				this.$TOOL.data.set("WATER_MARK",res.data.waterMark);
				this.$TOOL.data.set("WATER_MARK_CONTENT",res.data.waterMarkContent);
				this.$TOOL.data.set("WATER_MARK_SUBTEXT",res.data.waterMarkSubtext);
				this.$TOOL.data.set("PERMISSIONS", [
					"list.add",
					"list.edit",
					"list.delete",
					"user.add",
					"user.edit",
					"user.delete"
				]);
				this.appList = this.$router.sc_getMenu();
				this.userInfo = res.data.userInfo;
				this.waterMark = this.$TOOL.data.get("WATER_MARK");
				this.waterMarkContent = this.$TOOL.data.get("WATER_MARK_CONTENT");
				this.waterMarkSubtext = this.$TOOL.data.get("WATER_MARK_SUBTEXT");
			}
		},
		openMenu(item) {
			this.$nextTick(() => {
				this.$router.push({
					path: item.path,
				})
			})
		},
	}
}
</script>
<style scoped>
.head-background {
	background: linear-gradient(to right, #409eff, #409eff);
	color: #fff;
	border: 0px;
	border-radius: 0px;
}

.item-background {
	background: linear-gradient(to right, rgb(64 158 255), #9fceff);
	color: #fff;
	border-radius: 10px;
	margin-top: 2px
}

.icon-box {
	height: 70px;
	text-align: center;
	cursor: pointer;
}

.icon-box i {
	font-size: 26px;
	transition: color .15s linear;
}

.icon-box:hover i, .icon-box:hover p {
	color: #cccccc;
}

.icon-box p {
	color: #FFFFFF;
	margin-top: 15px;
	transition: color .15s linear;
}
</style>
