<template>
	<el-container>
		<el-header class="header-tabs">
			<el-tabs type="card" v-model="groupId" @tab-change="tabChange">
				<el-tab-pane label="阅卷管理" name="check"  tabActiveName="check"></el-tab-pane>
				<el-tab-pane label="成绩管理" name="grade"></el-tab-pane>
			</el-tabs>
		</el-header>
		<component :is="isComponent"/>
	</el-container>
</template>

<script>
import check from './check'
import grade from './grade'
export default {
	name: 'Exam Grade Manage',
	components: {
		check,
		grade,
	},
	data() {
		return {
			groupId:"check",
			isComponent:"check"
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
