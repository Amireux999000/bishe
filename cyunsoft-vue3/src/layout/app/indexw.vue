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
	<el-main class="nopadding" v-show="isPc=='0'">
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
	</el-main>
	<save-dialog v-if="dialog.save" ref="saveDialog" @closed="dialog.save=false"></save-dialog>
</template>

<script>
import JSEncrypt from "jsencrypt";
import saveDialog from '@/views/app/attend/wxAttendSave'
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
			APP_NAME: '',
			sysTitle: '',
			isPc: "0",
			accessToken: "",
			wxConfig: {
				corpId: '',
				orgId: ''
			},
			code: '',
			winUrl: '',
			appList: [],
			userInfo: {},
			waterMarkContent: '',
			waterMarkSubtext: '',
			waterMark: '0',
		}
	},
	mounted() {
		this._isMobile();
		this.getWxConfig();
		this.getSysInterfaceForLogin();
	},
	methods: {
		async getSysInterfaceForLogin() {
			let res = await this.$API.system.sysInterface.getSysInterfaceForLogin.get();
			if (res.code == 200) {
				this.APP_NAME = res.data.APP_NAME;
				if (res.data.sysTitle != undefined && res.data.sysTitle != '') {
					this.sysTitle = res.data.sysTitle;
					this.$CONFIG.APP_NAME = res.data.sysTitle;
				} else {
					this.sysTitle = this.$CONFIG.APP_NAME;
				}
				this.$TOOL.data.set("APP_NAME", this.sysTitle)
				document.title = "登录 - " + this.$CONFIG.APP_NAME;
				config.APP_NAME = this.$CONFIG.APP_NAME;
				this.$TOOL.data.set("ENCRYPTION_TYPE",res.data.encryptionType);
				this.$TOOL.data.set("PUBLIC_KEY",res.data.publicKey);
				this.$TOOL.data.set("ATTACH_HOST", res.data.pageOfficeHost)
				this.$TOOL.data.set("OFFICE_TYPE", res.data.officetype)
				this.$TOOL.data.set("OFD_TYPE",res.data.ofdtype);
				this.$TOOL.data.set("OPEN_ON_LINE_FLAG",res.data.openOnLineFlag);
				this.$TOOL.data.set("SYSTEM_GREY",res.data.systemGrey);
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
		showAttendList() {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open().setData({
					configId: this.userInfo.attend,
					accessToken: this.accessToken,
					corpId: this.wxConfig.corpId
				})
			})
		},
		async getWxConfig() {
			let res = await this.$API.chat.weiXin.getWxConfig.get();
			if (res.code == 200) {
				this.wxConfig.corpId = res.data.wxCorpId
				this.wxConfig.orgId = res.data.orgId
				this.wxLogin();
			}
		},
		async wxLogin() { // 非静默授权，第一次有弹框
			this.code = ''
			let protocol = window.location.protocol;
			let host = window.location.host;
			let local = protocol + "//" + host + "/#/wapp?p=" + this.isPc;
			this.code = this.getUrlCode().code // 截取code
			if (this.code == null || this.code === '') { // 如果没有code，则去请求
				window.location.href = "https://open.weixin.qq.com/connect/oauth2/authorize?appid=" + this.wxConfig.corpId +
					"&redirect_uri=" + encodeURIComponent(local) + "&response_type=code&scope=SCOPE&state=STATE#wechat_redirect"
			} else {
				if (this.isPc == "0") {
					let res = await this.$API.chat.weiXin.getWxUserInfo.get({
						code: this.code,
						orgId: this.wxConfig.orgId
					});
					if (res.code == 200) {
						this.$TOOL.cookie.set("TOKEN", res.data.token, {
							expires: this.form.autologin ? 24 * 60 * 60 : 0
						})
						this.$TOOL.data.set("USER_INFO", res.data.userInfo)
						this.$TOOL.data.set('APP_LANG', res.data.userInfo.language);
						this.$TOOL.data.set('APP_COLOR', res.data.userInfo.theme);
						this.accessToken = res.data.accessToken;
						this.$TOOL.data.set("MENU", res.data.appList);
						this.$TOOL.data.set("WATER_MARK", res.data.waterMark);
						this.$TOOL.data.set("WATER_MARK_CONTENT", res.data.waterMarkContent);
						this.$TOOL.data.set("WATER_MARK_SUBTEXT", res.data.waterMarkSubtext);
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
				} else {
					let res = await this.$API.chat.weiXin.getWxPcLogin.get({
						code: this.code,
						orgId: this.wxConfig.orgId
					});
					if (res.code == 200) {
						this.$TOOL.cookie.set("TOKEN", res.data.token, {
							expires: this.form.autologin ? 24 * 60 * 60 : 0
						})
						this.$TOOL.data.set("USER_INFO", res.data.userInfo)
						this.$TOOL.data.set('APP_LANG', res.data.userInfo.language);
						this.$TOOL.data.set('APP_COLOR', res.data.userInfo.theme);
						this.$TOOL.data.set("MSG_TIME",res.data.msgtime);
						this.$TOOL.data.set("WATER_MARK",res.data.waterMark);
						this.$TOOL.data.set("WATER_MARK_CONTENT",res.data.waterMarkContent);
						this.$TOOL.data.set("WATER_MARK_SUBTEXT",res.data.waterMarkSubtext);
						var menu = await this.$API.system.menu.myMenus.get()
						if (menu.code == 200) {
							if (menu.data.menu.length == 0) {
								this.islogin = false
								this.$alert("当前用户无任何菜单权限，请联系系统管理员", "无权限访问", {
									type: 'error',
									center: true
								})
								return false
							}
							this.$TOOL.data.set("MENU", menu.data.menu)
							this.$TOOL.data.set("PERMISSIONS", [
								"list.add",
								"list.edit",
								"list.delete",
								"user.add",
								"user.edit",
								"user.delete"
							])
							this.$router.replace({
								path: '/'
							})
						}
					}
				}
			}
		},
		getUrlCode() { // 截取url中的code方法
			var url = location.search
			this.winUrl = url
			var theRequest = new Object()
			if (url.indexOf("?") != -1) {
				var str = url.substr(1)
				var strs = str.split("&")
				for (var i = 0; i < strs.length; i++) {
					theRequest[strs[i].split("=")[0]] = (strs[i].split("=")[1])
				}
			}
			return theRequest
		},
		openMenu(item) {
			this.$nextTick(() => {
				this.$router.push({
					path: item.path,
				})
			})
		},
		_isMobile() {
			if (navigator.userAgent.match(/(phone|pad|pod|iPhone|iPod|ios|iPad|Android|Mobile|BlackBerry|IEMobile|MQQBrowser|JUC|Fennec|wOSBrowser|BrowserNG|WebOS|Symbian|Windows Phone)/i)) {
				this.isPc = "0"
			} else {
				this.isPc = "1"
			}
		}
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
