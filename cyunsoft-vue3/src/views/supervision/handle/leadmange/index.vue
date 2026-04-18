<template>
	<el-container>
		<el-header class="header-tabs">
			<el-tabs type="card" v-model="groupId" @tab-change="tabChange">
				<el-tab-pane label="督查事件" name="supervision"  tabActiveName="supervision"></el-tab-pane>
				<el-tab-pane label="处理过程" name="process"></el-tab-pane>
			</el-tabs>
		</el-header>
		<component :is="isComponent"/>
	</el-container>
</template>

<script>
import supervision from './supervision'
import process from './process'
export default {
	name: 'Supervsion Lead Manage',
	components: {
		supervision,
		process,
	},
	data() {
		return {
			groupId:"supervision",
			isComponent:"supervision"
		}
	},
	methods: {
		tabChange(name){
			this.isComponent = name;
		},
	}
}
</script>

<style>
</style>
