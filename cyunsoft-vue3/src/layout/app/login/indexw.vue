<template>
消息跳转中...
</template>
<script>
import JSEncrypt from "jsencrypt";
import {convertMessageUrl, setSystemGrey} from "@/utils/util"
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
			sysTitle:"",
			accessToken:"",
			wxConfig: {
				corpId: '',
				orgId: ''
			},
			code: '',
			winUrl: '',
			appList: [],
			userInfo: {},
			waterMarkContent:'',
			waterMarkSubtext:'',
			waterMark:'0',
		}
	},
	mounted() {
		this.getSysInterfaceForLogin();
		this._isMobile();
		this.getWxConfig();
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
			let  protocol = window.location.protocol;
			let  host = window.location.host;
			let  local = protocol+"//"+host+"/#/wapp/login?view="+this.view+"&recordId="+this.recordId+"&p="+this.isPc;
			this.code = this.getUrlCode().code // 截取code
			let url = "https://open.weixin.qq.com/connect/oauth2/authorize?appid=" + this.wxConfig.corpId +
				"&redirect_uri=" + encodeURIComponent(local) + "&response_type=code&scope=SCOPE&state=STATE#wechat_redirect";
			if (this.code == null || this.code === '') { // 如果没有code，则去请求
				window.location.href = url
			} else {
				if (this.isPc=="0") {
					let res = await this.$API.chat.weiXin.getWxUserInfo.get({code: this.code, orgId: this.wxConfig.orgId});
					if (res.code == 200) {
						this.$TOOL.cookie.set("TOKEN", res.data.token, {
							expires: this.form.autologin ? 24 * 60 * 60 : 0
						})
						this.$TOOL.data.set("USER_INFO", res.data.userInfo)
						this.$TOOL.data.set('APP_LANG', res.data.userInfo.language);
						this.$TOOL.data.set('APP_COLOR', res.data.userInfo.theme);
						this.accessToken= res.data.accessToken;
						this.$TOOL.data.set("MENU", res.data.appList);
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
						convertMessageUrl(this.view,this.recordId);
					}
				} else {
					let res = await this.$API.chat.weiXin.getWxPcLogin.get({code: this.code, orgId: this.wxConfig.orgId});
					if (res.code == 200) {
						this.$TOOL.cookie.set("TOKEN", res.data.token, {
							expires: this.form.autologin ? 24 * 60 * 60 : 0
						})
						this.$TOOL.data.set("USER_INFO", res.data.userInfo)
						this.$TOOL.data.set('APP_LANG', res.data.userInfo.language);
						this.$TOOL.data.set('APP_COLOR', res.data.userInfo.theme);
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
							alert(this.view);
							alert(this.recordId);
							//convertMessageUrl();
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
