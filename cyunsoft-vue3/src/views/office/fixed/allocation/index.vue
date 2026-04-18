<template>
	<el-container>
		<el-header class="header-tabs">
			<el-tabs type="card" v-model="groupId" @tab-change="tabChange">
				<el-tab-pane label="资产调拨" name="send"  :tabActiveName="true"></el-tab-pane>
				<el-tab-pane label="调拨记录" name="myallocation"></el-tab-pane>
			</el-tabs>
		</el-header>
		<component :is="isComponent"/>
	</el-container>
</template>

<script>
import send from './send'
import myallocation from './myallocation'
export default {
	name: 'Fixed Allocation',
	components: {
		send,
		myallocation,
	},
	data() {
		return {
			groupId: "send",
			isComponent:"send"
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
