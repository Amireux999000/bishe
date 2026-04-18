<template>
	消息跳转中...
</template>
<script>
import {convertMessageUrl, setSystemGrey} from "@/utils/util"
import * as dd from "dingtalk-jsapi";
import JSEncrypt from "jsencrypt";
import config from "@/config";
export default {
	emits: ['success', 'closed'],
	components: {
	},
	data() {
		return {
			dialog: {
				save: false,
			},
			view: this.$route.query.view,
			recordId: this.$route.query.recordId,
			form: {
				autologin: false
			},
			isPc:"0",
			accessToken:"",
			code: '',
			ddConfig: {
				agentId:"",
				corpId: '',
				orgId: '',
			},
			appList: [],
			userInfo: {},
			waterMarkContent:'',
			waterMarkSubtext:'',
			waterMark:'0',
		}
	},
	mounted() {
		this.getDingDingConfig();
		this.getSysInterfaceForLogin();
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
		async getDingDingConfig() {
			let res = await this.$API.chat.dingDing.getDdConfig.get();
			if (res.code == 200) {
				this.ddConfig.corpId = res.data.dingdingCorpId
				this.ddConfig.agentId =  res.data.dingdingAgentId
				this.ddConfig.orgId = res.data.orgId
				this.dingDingLogin();
			}
		},
		showAttendList(){
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open().setData({configId:this.userInfo.attend,accessToken:this.accessToken,corpId:this.ddConfig.corpId,agentId:this.ddConfig.agentId})
			})
		},
		dingDingLogin() {
			this._isMobile();
			let that = this;
			dd.runtime.permission.requestAuthCode({
				corpId: that.ddConfig.corpId,
				onSuccess: async function (result) {
					that.code = result.code;
					if (that.isPc=="0") {
						let res = await that.$API.chat.dingDing.getDingDingUserInfo.get({code: that.code, orgId: that.ddConfig.orgId});
						if (res.code == 200) {
							that.$TOOL.cookie.set("TOKEN", res.data.token, {
								expires: that.form.autologin ? 24 * 60 * 60 : 0
							})
							that.$TOOL.data.set("USER_INFO", res.data.userInfo)
							that.$TOOL.data.set('APP_LANG', res.data.userInfo.language);
							that.$TOOL.data.set('APP_COLOR', res.data.userInfo.theme);
							that.accessToken = res.data.accessToken;
							that.$TOOL.data.set("MENU", res.data.appList);
							that.$TOOL.data.set("WATER_MARK",res.data.waterMark);
							that.$TOOL.data.set("WATER_MARK_CONTENT",res.data.waterMarkContent);
							that.$TOOL.data.set("WATER_MARK_SUBTEXT",res.data.waterMarkSubtext);
							that.$TOOL.data.set("PERMISSIONS", [
								"list.add",
								"list.edit",
								"list.delete",
								"user.add",
								"user.edit",
								"user.delete"
							]);
							that.appList = that.$router.sc_getMenu();
							that.userInfo = res.data.userInfo;
							that.waterMark = that.$TOOL.data.get("WATER_MARK");
							that.waterMarkContent = that.$TOOL.data.get("WATER_MARK_CONTENT");
							that.waterMarkSubtext = that.$TOOL.data.get("WATER_MARK_SUBTEXT");
							convertMessageUrl(that.view,that.recordId);
						}
					} else {
						let res = await that.$API.chat.dingDing.getDdPcLogin.get({code: that.code, orgId: that.ddConfig.orgId});
						if (res.code == 200) {
							that.$TOOL.cookie.set("TOKEN", res.data.token, {
								expires: that.form.autologin ? 24 * 60 * 60 : 0
							})
							that.$TOOL.data.set("USER_INFO", res.data.userInfo)
							that.$TOOL.data.set('APP_LANG', res.data.userInfo.language);
							that.$TOOL.data.set('APP_COLOR', res.data.userInfo.theme);
							var menu = await that.$API.system.menu.myMenus.get()
							if (menu.code == 200) {
								if (menu.data.menu.length == 0) {
									that.islogin = false
									that.$alert("当前用户无任何菜单权限，请联系系统管理员", "无权限访问", {
										type: 'error',
										center: true
									})
									return false
								}
								that.$TOOL.data.set("MENU", menu.data.menu)
								that.$TOOL.data.set("PERMISSIONS", [
									"list.add",
									"list.edit",
									"list.delete",
									"user.add",
									"user.edit",
									"user.delete"
								])
								that.$router.replace({
									path: '/'
								})
							}
						}
					}
				}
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
