<template>
	<el-container style="height: 40%;overflow: auto;">
		<el-main class="nopadding">
			<sc-water-mark ref="wm" :text="waterMarkContent" :subtext="waterMarkSubtext" :showWater="waterMark=='1'">
			<el-tabs tab-position="top" style="padding-left: 10px;padding-right: 10px;height: 100%;overflow: auto;" v-model="groupId" @tab-change="tabChange">
						<el-tab-pane label="我的文件" name="myfilelist" :tabActiveName="true">
							<el-header>
								<el-input placeholder="输入关键字进行过滤" v-model="groupFilterText" clearable></el-input>
							</el-header>
							<el-main class="nopadding">
								<el-tree ref="fileFolder" class="menu" node-key="folderId" :data="fileFolderList" :props="groupsProps" :current-node-key="''" :highlight-current="true" :expand-on-click-node="false"
										 :filter-node-method="groupFilterNode" @node-click="groupClick">
									<template #default="{node, data}">
										<span class="custom-tree-node">
											<span class="label">{{ node.label }}</span>
											<span class="code">{{ data.code }}</span>
										</span>
									</template>
								</el-tree>
							</el-main>
						</el-tab-pane>
						<el-tab-pane label="他人共享" name="sharefilelist">
							<el-empty v-if="shareFolderList.length==0" description="暂无共享文件" :image-size="50"></el-empty>
							<el-row :gutter="0" class="box">
								<el-col :span="24" v-for="item in shareFolderList" :key="item.folderId" style="cursor: pointer" @click="showShareFileList(item)">
									<div class="icon-box">
										<el-icon><el-icon-folder-opened/></el-icon><div style="margin-left:15px;font-size:14px;font-weight: 600;position:relative;top:-8px;display: inline-block">{{ item.folderName }}</div>
										<p style="float: right;padding-top:4px;">{{item.createUserName}}</p>
									</div>
								</el-col>
							</el-row>
						</el-tab-pane>
			</el-tabs>
			</sc-water-mark>
		</el-main>
	</el-container>
	<el-container style="height: 60%;">
	<sc-water-mark ref="wm" :text="waterMarkContent" :subtext="waterMarkSubtext" :showWater="waterMark=='1'" style="height: 100%">
		<component :ref="groupId" :is="isComponent" @changefoldersuccess="updateDate"/>
	</sc-water-mark>
	</el-container>
</template>

<script>
import myfilelist from './myfilelist'
import sharefilelist from './sharefilelist'
export default {
	name: 'Personal File',
	components: {
		myfilelist,
		sharefilelist,
	},
	data() {
		return {
			dialog: {
				save: false,
			},
			groupId: "myfilelist",
			isComponent: "myfilelist",
			showGrouploading: false,
			groupFilterText: '',
			fileFolderList: [],
			shareFolderList:[],
			groupsProps: {
				label: "folderName",
				value: "folderId"
			},
			rules: {},
			waterMarkContent: '',
			waterMarkSubtext: '',
			waterMark: '0',
		}
	},
	watch: {
		groupFilterText(val) {
			this.$refs.fileFolder.filter(val);
		}
	},
	mounted() {
		this.waterMark = this.$TOOL.data.get("WATER_MARK");
		this.waterMarkContent = this.$TOOL.data.get("WATER_MARK_CONTENT");
		this.waterMarkSubtext = this.$TOOL.data.get("WATER_MARK_SUBTEXT");
		this.getPersonalFileFolderGroup()
	},
	methods: {
		showShareFileList(item)
		{
			this.$refs.sharefilelist.initSharePersonalFileList(item)
		},
		async getSharePersonalFileFolder(){
			var res = await this.$API.file.personalFile.getSharePersonalFileFolder.get();
			this.shareFolderList = res.data;
		},
		updateDate(){
			this.getPersonalFileFolderGroup();
		},
		tabChange(name) {
			this.groupId = name;
			this.isComponent = name;
			if(name=="sharefilelist")
			{
				this.getSharePersonalFileFolder();
			}
		},
		//加载树数据
		async getPersonalFileFolderGroup() {
			this.showGrouploading = true;
			var res = await this.$API.file.personalFile.getPersonalFolderTree.get();
			this.showGrouploading = false;
			this.fileFolderList = res.data;
		},
		//树过滤
		groupFilterNode(value, data) {
			if (!value) return true;
			return data.folderName.indexOf(value) !== -1;
		},
		//树点击事件
		groupClick(data) {
			this.$refs.myfilelist.setHistory(data.folderId,data.folderName);
		},
		async handleFolderSuccess(data) {
			var res = await this.$API.file.personalFile.getPersonalFolderTree.get();
			if (res.code == 200) {
				this.fileFolderList = res.data;
			}
		},
	}
}
</script>

<style scoped>
.custom-tree-node {
	/*display: flex;*/
	flex: 1;
	align-items: center;
	justify-content: space-between;
	font-size: 14px;
	padding-right: 24px;
	height: 100%;
}

.custom-tree-node .code {
	font-size: 12px;
	color: #999;
}

.custom-tree-node .do {
	margin-left: 10px;
	display: none;
}

.custom-tree-node:hover .code {
	display: none;
}

.custom-tree-node:hover .do {
	margin-left: 10px;
	display: inline-block;
}
.box {border-top: 1px solid #eee;border-left: 1px solid #eee;}
.icon-box {height:46px;background: #fff;border-bottom: 1px solid #eee;border-right: 1px solid #eee;color: #666;padding:10px;}
.icon-box i {font-size: 26px;transition: color .15s linear;}
.icon-box p {color: #999;mtransition: color .15s linear;}
.icon-box:hover i, .icon-box:hover p {color: #5cb6ff;}

.dark .box {border-color: var(--el-border-color-light);}
.dark .icon-box {background: var(--el-bg-color-overlay);border-color: var(--el-border-color-light);}
</style>

