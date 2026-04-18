<template>
	<div :class="['widgets-home', customizing?'customizing':'']" ref="main">
		<div class="widgets-content">
			<div class="widgets-top">
				<div class="widgets-top-title" style="width: 70%;">
					<el-carousel height="40px" direction="vertical" :autoplay="true" style="float: left;width: 100%;">
						<el-carousel-item v-for="item in emergencyList" :key="item.recordId" style="line-height: 40px;">
							<h4 class="medium" style="display: inline-block;font-size: 16px;">【{{item.emergencyTypeName}}】{{ item.title }}</h4>
							<div style="display: inline;padding-left: 20px;font-size: 14px;color: #909399; " :title="item.remark">{{item.remark}}</div>
						</el-carousel-item>
					</el-carousel>
				</div>
				<div class="widgets-top-actions">
					<el-button v-if="customizing" type="primary" icon="el-icon-check" round @click="save">完成</el-button>
					<el-button v-else type="primary" icon="el-icon-edit" round @click="custom">自定义</el-button>
				</div>
			</div>
			<div v-if="banner.status==='1'" :style="'height:'+banner.height+'px;margin-bottom: 10px'">
				<el-carousel :autoplay="banner.autoplay==='1'" :interval="banner.autoInterval" :type="banner.type" :indicator-position="banner.indicatorPosition" :loop="banner.isLoop==='1'">
					<el-carousel-item v-for="item in banner.itemContent" :key="item">
						<img :src="item.image" style="width: 100%;height: 100%"/>
						<div style="position: absolute;top:0;left:0;font-weight: 600;width: 100%;text-align: center">
							<span :style="'line-height:'+banner.height+'px;color:'+item.color+' ;font-weight: 600;font-size: '+item.fontSize+'px'">{{item.slogan}}</span>
						</div>
					</el-carousel-item>
				</el-carousel>
			</div>
			<el-row :gutter="15">
				<el-col :lg="6">
					<el-card shadow="never" style="background-color: #4c96e6;color: white;">
						<template #header>
							<span>待办审批</span>
							<span style="float:right;font-size: 26px;font-weight: 500">{{pendingInfo.bpmTotal}}</span>
						</template>
						<div>
							<div>
								<el-icon style="width: 3em;height: 3em;border-radius:1.5em;background: #606266;padding: 0.5em;opacity:0.5">
									<sc-icon-allocation style="width: 2em;height: 2em;"/>
								</el-icon>
								<span style="font-size: 16px;float: right;line-height: 3em;">Pending Process</span>
							</div>
						</div>
					</el-card>
				</el-col>
				<el-col :lg="6">
					<el-card shadow="never" style="background-color: #3ccba9;color: white;">
						<template #header>
							<span>待办任务</span>
							<span style="float:right;font-size: 26px;font-weight: 500">{{pendingInfo.itemTotal}}</span>
						</template>
						<div>
							<div>
								<el-icon style="width: 3em;height: 3em;border-radius:1.5em;background: #606266;padding: 0.5em;opacity:0.5">
									<el-icon-suitcase style="width: 2em;height: 2em;"/>
								</el-icon>
								<span style="font-size: 16px;float: right;line-height: 3em;">Pending Items</span>
							</div>
						</div>
					</el-card>
				</el-col>
				<el-col :lg="6">
					<el-card shadow="never" style="background-color: #f4b356;color: white;">
						<template #header>
							<span>待办日程</span>
							<span style="float:right;font-size: 26px;font-weight: 500">{{pendingInfo.calendarTotal}}</span>
						</template>
						<div>
							<div>
								<el-icon style="width: 3em;height: 3em;border-radius:1.5em;background: #606266;padding: 0.5em;opacity:0.5">
									<el-icon-calendar style="width: 2em;height: 2em;"/>
								</el-icon>
								<span style="font-size: 16px;float: right;line-height: 3em;">Pending Calendar</span>
							</div>
						</div>
					</el-card>
				</el-col>
				<el-col :lg="6">
					<el-card shadow="never" style="background-color: #f96377;color: white;">
						<template #header>
							<span>我的会议</span>
							<span style="float:right;font-size: 26px;font-weight: 500">{{pendingInfo.meetingTotal}}</span>
						</template>
						<div>
							<div>
								<el-icon style="width: 3em;height: 3em;border-radius:1.5em;background: #606266;padding: 0.5em;opacity:0.5">
									<el-icon-data-analysis style="width: 2em;height: 2em;"/>
								</el-icon>
								<span style="font-size: 16px;float: right;line-height: 3em;">Pending Meeting</span>
							</div>
						</div>
					</el-card>
				</el-col>
			</el-row>
			<div class="widgets" ref="widgets">
				<div class="widgets-wrapper">
					<div v-if="nowCompsList.length<=0" class="no-widgets">
						<el-empty image="img/no-widgets.svg" description="没有部件啦" :image-size="280"></el-empty>
					</div>
					<el-row :gutter="15">
						<el-col v-for="(item, index) in grid.layout" v-bind:key="index" :md="item" :xs="24">
							<draggable v-model="grid.copmsList[index]" animation="200" handle=".customize-overlay" group="people" item-key="com" dragClass="aaaaa" force-fallback fallbackOnBody class="draggable-box">
								<template #item="{ element }">
									<div class="widgets-item" v-if="allComps[element]!=null">
										<component :is="allWidgetComps[element]"></component>
										<div v-if="customizing" class="customize-overlay">
											<el-button class="close" type="danger" plain icon="el-icon-close" size="small" @click="remove(element)"></el-button>
											<label><el-icon><component :is="allComps[element].icon" /></el-icon>{{ allComps[element].title }}</label>
										</div>
									</div>
								</template>
							</draggable>
						</el-col>
					</el-row>
				</div>
			</div>
		</div>
		<div v-if="customizing" class="widgets-aside">
			<el-container>
				<el-header>
					<div class="widgets-aside-title"><el-icon><el-icon-circle-plus-filled/></el-icon>添加部件</div>
					<div class="widgets-aside-close" @click="close()"><el-icon><el-icon-close /></el-icon></div>
				</el-header>
				<el-header style="height:auto">
					<div class="selectLayout">
						<div class="selectLayout-item item01" :class="{active:grid.layout.join(',')=='12,12'}" @click="setLayout([12,12])">
							<el-row :gutter="2">
								<el-col :span="12"><span></span></el-col>
								<el-col :span="12"><span></span></el-col>
							</el-row>
						</div>
						<div class="selectLayout-item item02" :class="{active:grid.layout.join(',')=='12,6,6'}" @click="setLayout([12,6,6])">
							<el-row :gutter="2">
								<el-col :span="12"><span></span></el-col>
								<el-col :span="6"><span></span></el-col>
								<el-col :span="6"><span></span></el-col>
							</el-row>
						</div>
						<div class="selectLayout-item item03" :class="{active:grid.layout.join(',')=='24,16,8'}" @click="setLayout([24,16,8])">
							<el-row :gutter="2">
								<el-col :span="24"><span></span></el-col>
								<el-col :span="16"><span></span></el-col>
								<el-col :span="8"><span></span></el-col>
							</el-row>
						</div>
						<div class="selectLayout-item item03" :class="{active:grid.layout.join(',')=='24,12,12'}" @click="setLayout([24,12,12])">
							<el-row :gutter="2">
								<el-col :span="24"><span></span></el-col>
								<el-col :span="12"><span></span></el-col>
								<el-col :span="12"><span></span></el-col>
							</el-row>
						</div>
						<div class="selectLayout-item item04" :class="{active:grid.layout.join(',')=='24'}" @click="setLayout([24])">
							<el-row :gutter="2">
								<el-col :span="24"><span></span></el-col>
								<el-col :span="24"><span></span></el-col>
								<el-col :span="24"><span></span></el-col>
							</el-row>
						</div>
					</div>
				</el-header>
				<el-main class="nopadding">
					<div class="widgets-list">
						<div v-if="widgetList.length<=0" class="widgets-list-nodata">
							<el-empty description="没有部件啦" :image-size="60"></el-empty>
						</div>
						<div v-for="item in widgetList" :key="item.title" class="widgets-list-item">
							<div class="item-logo"><el-icon><component :is="item.icon" /></el-icon></div>
							<div class="item-info">
								<h2>{{ item.title }}</h2>
								<p>{{ item.description }}</p>
							</div>
							<div class="item-actions">
								<el-button type="primary" icon="el-icon-plus" size="small" @click="push(item)"></el-button>
							</div>
						</div>
					</div>
				</el-main>
				<el-footer style="height:51px;">
					<el-button size="small" @click="backDefaul()">恢复默认</el-button>
				</el-footer>
			</el-container>
		</div>
	</div>
</template>

<script>
	import allWidgetComps from './components'

	export default {
		components: {
			allWidgetComps
		},
		data() {
			return {
				pendingInfo:{
					bpmTotal:0,
					itemTotal:0,
					calendarTotal:0,
					meetingTotal:0
				},
				banner:{},
				timer:null,
				emergencyList:[],
				allWidgetComps:allWidgetComps,
				widgetList:[],
				customizing: false,
				allComps: {},
				selectLayout: [],
				defaultGrid:[["shortmenu","news","docrev"],["time","bpm","docsend","meeting"],[]],
				grid: []
			}
		},
		created(){
			this.grid = {
				copmsList:JSON.parse(this.$TOOL.data.get("USER_INFO").copmsList),
				layout:JSON.parse(this.$TOOL.data.get("USER_INFO").layout),
			}
			clearInterval(this.timer)
			this.timer = null
		},
		beforeUnmount() {
			clearInterval(this.timer);
			this.timer = null
		},
		mounted() {
			this.getAllComps();
			this.$emit('on-mounted');
			this.getEmergencyListForDesk();
			this.getMyPendingInfo();
			this.setTimer();
			this.getSysBannerConfig();
		},
		computed: {
			nowCompsList(){
				return this.grid.copmsList.reduce(function(a, b){return a.concat(b)})
			}
		},
		methods: {
			setTimer() {
				if(this.timer == null) {
					this.timer = setInterval( () => {
						this.getEmergencyListForDesk();
					}, this.$TOOL.data.get("MSG_TIME"))
				}
			},
			async getAllComps()
			{
				var res = await this.$API.system.sysDeskConfig.getAllComps.get();
				if (res.code == 200) {
					this.allComps = res.data;
				}
			},
			//开启自定义
			async custom(){
				var res = await this.$API.system.sysDeskConfig.getDeskConfigList.get();
				if (res.code == 200) {
					this.widgetList = res.data;
					this.customizing = true
					const oldWidth = this.$refs.widgets.offsetWidth
					this.$nextTick(() => {
						const scale =  this.$refs.widgets.offsetWidth / oldWidth
						this.$refs.widgets.style.setProperty('transform', `scale(${scale})`)
					})
				}


			},
			//设置布局
			setLayout(layout){
				this.grid.layout = layout
				if(layout.join(',')=='24'){
					this.grid.copmsList[0] = [...this.grid.copmsList[0],...this.grid.copmsList[1]]
					this.grid.copmsList[1] = [...this.grid.copmsList[0],...this.grid.copmsList[1],...this.grid.copmsList[2]]
					this.grid.copmsList[2] = []
					this.grid.copmsList[3] = []
				}
			},
			//追加
			push(item){
				let target = this.grid.copmsList[0]
				target.push(item.key)
			},
			//隐藏组件
			remove(item){
				var newCopmsList = this.grid.copmsList
				newCopmsList.forEach((obj, index) => {
					var newObj = obj.filter(o=>o!=item)
					newCopmsList[index] = newObj;
				})
			},
			//保存
			async save(){
				this.customizing = false
				this.$refs.widgets.style.removeProperty('transform')
				this.$TOOL.data.set("grid", this.grid)
				var res = await this.$API.system.user.update.post(
					{
						accountId : this.$TOOL.data.get("USER_INFO").accountId,
						copmsList:JSON.stringify(this.grid.copmsList),
						layout:JSON.stringify(this.grid.layout)
					}
				);
				if (res.code == 200) {
					let userInfo = this.$TOOL.data.get("USER_INFO");
					userInfo.copmsList=JSON.stringify(this.grid.copmsList);
					userInfo.layout=JSON.stringify(this.grid.layout);
					this.$TOOL.data.set("USER_INFO",userInfo);
					this.$message.success("操作成功")
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
			},
			//恢复默认
			async backDefaul(){
				this.customizing = false
				this.$refs.widgets.style.removeProperty('transform')
				this.grid.layout=[12,12]
				this.grid.copmsList = this.defaultGrid
				this.$TOOL.data.set("grid", this.grid)
				var res = await this.$API.system.user.update.post(
					{
						accountId : this.$TOOL.data.get("USER_INFO").accountId,
						copmsList:JSON.stringify(this.grid.copmsList),
						layout:JSON.stringify(this.grid.layout)
					}
				);
				if (res.code == 200) {
					let userInfo = this.$TOOL.data.get("USER_INFO");
					userInfo.copmsList=JSON.stringify(this.grid.copmsList);
					userInfo.layout=JSON.stringify(this.grid.layout);
					this.$TOOL.data.set("USER_INFO",userInfo);
					this.$message.success("操作成功")
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
			},
			//关闭
			close(){
				this.customizing = false
				this.$refs.widgets.style.removeProperty('transform')
			},
			async getEmergencyListForDesk(){
				var res = await this.$API.info.emergency.getEmergencyListForDesk.get();
				this.emergencyList = res.data;
			},
			async getSysBannerConfig() {
				var res = await this.$API.system.sysBannerConfig.getSysBannerConfig.get();
				if (res.code == 200) {
					if(res.data!=null)
					{
						this.banner = res.data;
						this.banner.itemContent = JSON.parse(res.data.itemContent);
					}
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
			},
			async getMyPendingInfo() {
				var res = await this.$API.system.pending.getMyPendingInfo.get();
				if (res.code == 200) {
					this. pendingInfo= res.data;
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
			}
		}
	}
</script>

<style scoped lang="scss">
:deep(.el-carousel){
	height: 100%
}
:deep(.el-carousel__container){
	height: 100%
}
	.widgets-home {display: flex;flex-direction: row;flex: 1;height: 100%;}
	.widgets-content {flex: 1;overflow: auto;overflow-x:hidden;padding:5px;}
	.widgets-aside {width: 360px;background: #fff;box-shadow: 0 0 10px rgba(0,0,0,.1);position: relative;overflow: auto;}
	.widgets-aside-title {font-size: 14px;display: flex;align-items: center;justify-content: center;}
	.widgets-aside-title i {margin-right: 10px;font-size: 18px;}
	.widgets-aside-close {font-size: 18px;width:30px;height: 30px;display: flex;align-items: center;justify-content: center;border-radius: 3px;cursor: pointer;}
	.widgets-aside-close:hover {background: rgba(180,180,180,0.1);}

	.widgets-top {margin-bottom: 5px;display: flex;justify-content: space-between;align-items: center;}
	.widgets-top-title {font-size: 18px;font-weight: bold;}

	.widgets {transform-origin: top left;transition: transform .15s;}

	.draggable-box {height: 100%;}

	.customizing .widgets-wrapper {margin-right:-360px}
	.customizing .widgets-wrapper .el-col {padding-bottom:15px;}
	.customizing .widgets-wrapper .draggable-box {border: 1px dashed var(--el-color-primary);padding:15px;}
	.customizing .widgets-wrapper .no-widgets {display: none;}
	.customizing .widgets-item {position: relative;margin-bottom: 15px;}
	.customize-overlay {position: absolute;top:0;right:0;bottom:0;left:0;z-index: 1;display: flex;flex-direction: column;align-items: center;justify-content: center;background: rgba(255,255,255,0.9);cursor: move;}
	.customize-overlay label {background: var(--el-color-primary);color: #fff;height:40px;padding:0 30px;border-radius: 40px;font-size: 18px;display: flex;align-items: center;justify-content: center;cursor: move;}
	.customize-overlay label i {margin-right: 15px;font-size: 24px;}
	.customize-overlay .close {position: absolute;top:15px;right:15px;}
	.customize-overlay .close:focus, .customize-overlay .close:hover {background: var(--el-button-hover-color);}

	.widgets-list {}
	.widgets-list-item {display: flex;flex-direction: row;padding:15px;align-items: center;}
	.widgets-list-item .item-logo {width: 40px;height: 40px;border-radius: 50%;background: rgba(180,180,180,0.1);display: flex;align-items: center;justify-content: center;font-size: 18px;margin-right: 15px;color: #6a8bad;}
	.widgets-list-item .item-info {flex: 1;}
	.widgets-list-item .item-info h2 {font-size: 16px;font-weight: normal;cursor: default;}
	.widgets-list-item .item-info p {font-size: 12px;color: #999;cursor: default;}
	.widgets-list-item:hover {background: rgba(180,180,180,0.1);}

	.widgets-wrapper .sortable-ghost {opacity: 0.5;}

	.selectLayout {width: 100%;display: flex;}
	.selectLayout-item {width:60px;height:60px;border: 2px solid var(--el-border-color-light);padding:5px;cursor: pointer;margin-right: 15px;}
	.selectLayout-item span {display: block;background: var(--el-border-color-light);height:46px;}
	.selectLayout-item.item03 span {height:30px;}
	.selectLayout-item.item03 .el-col:nth-child(1) span {height:14px;margin-bottom: 2px;}
	.selectLayout-item.item04 span {height:14px;margin-bottom: 2px;}
	.selectLayout-item:hover {border-color: var(--el-color-primary);}
	.selectLayout-item.active {border-color: var(--el-color-primary);}
	.selectLayout-item.active span {background: var(--el-color-primary);}


	.dark {
		.widgets-aside {background: #2b2b2b;}
		.customize-overlay {background: rgba(43,43,43,0.9);}
	}

	@media (max-width: 992px){
		.customizing .widgets {transform: scale(1) !important;}
		.customizing .widgets-aside {width: 100%;position: absolute;top:50%;right:0;bottom:0;}
		.customizing .widgets-wrapper {margin-right:0;}
	}

</style>
