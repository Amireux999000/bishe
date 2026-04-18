<template>
	<el-container>
		<el-header class="header-tabs">
			<el-tabs type="card" v-model="groupId" @tab-change="tabChange">
				<el-tab-pane label="物资申请" name="create-apply"  :tabActiveName="true"></el-tab-pane>
				<el-tab-pane label="申请记录" name="myapply"></el-tab-pane>
			</el-tabs>
		</el-header>
		<component :is="isComponent"/>
	</el-container>
</template>

<script>
import createApply from './create'
import myapply from './myapply'
export default {
	name: 'Office Supplies Apply',
	components: {
		createApply,
		myapply,
	},
	data() {
		return {
			groupId: "create-apply",
			isComponent:"createApply"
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
