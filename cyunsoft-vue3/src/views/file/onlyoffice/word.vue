<template>
	<div style="height: 700px;" id="table_excel">
		<div id="placeholder"></div>
	</div>
</template>
<script>
export default {
	data() {
		return {
			config: {
				"type": "desktop",
				"document": {
					"width": "100%", //打开窗口宽度
					"height": "100%", //打开窗口高度
					"fileType": "docx",//文档类型
					"key": (new Date()).valueOf() + "A",
					"title": "xxx.docx",
					"url": "http://192.168.3.7:91/get/file/getFileDown?attachId=E373FFB3-AC21-4851-8283-D4673E1317FA",
					"info": {
						"owner": "刘绍全",//文件创建者名称
						"uploaded": "2022-12-25" //文件创建时间
					},
					"permissions": {
						"edit": true, //（文件是否可以编辑，false时文件不可编辑）
						"fillForms": true,//定义是否能在文档中填充表单
						"print":true, //定义文档是否能打印
						"review": false,//第一是否显示审阅文档菜单
						"comment": true,  //定义是否可以注释文档。如果注释权限设置为“ true”，则文档侧栏将包含“注释”菜单选项；只有将mode参数设置为edit时才生效，默认值与edit参数的值一致。
						"copy":true, //是否允许您将内容复制到剪贴板。默认值为true。
						"download":true, //定义是否可以下载文档或仅在线查看或编辑文档。如果下载权限设置为“false”下载为菜单选项将没有。默认值为true。
						"modifyContentControl": true, //定义是否可以更改内容控件设置。仅当mode参数设置为edit时，内容控件修改才可用于文档编辑器。默认值为true。
						"modifyFilter": true, //定义过滤器是否可以全局应用（true）影响所有其他用户，或局部应用（false），即仅适用于当前用户。如果将mode参数设置为edit，则过滤器修改仅对电子表格编辑器可用。默认值为true。
					}
				},
				"documentType": "word",
				"editorConfig": {
					"lang": "zh-CN",
					"mode": "edit",
					"recent": [],
					"callbackUrl": "http://192.168.3.7:91/office/saveOnlyOfficeFile?attachId=E373FFB3-AC21-4851-8283-D4673E1317FA",
					"customization": {
						"forcesave": "true",
						"logo": {
							//"image": "http://192.168.3.7:91/assets/img/logo.png",
							//"imageEmbedded": "http://192.168.3.7:91/assets/img/logo.png",
							//"url": "https://www.cyoasoft.com"
						}
					}
				},
			}
		}
	},
	mounted() {
		var docEditor = new DocsAPI.DocEditor("placeholder", this.config);
	},
	methods:{

	}
}
</script>
