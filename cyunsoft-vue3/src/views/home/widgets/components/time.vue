<template>
	<el-card shadow="hover" header="时钟" class="item-background">
		<div class="time">
			<h2>{{day}}<span style="margin-left: 20px">{{week}}</span><span style="margin-left: 20px;font-size: 24px">{{time}}</span></h2>
		</div>
	</el-card>
</template>

<script>
	export default {
		title: "动态时钟",
		icon: "el-icon-clock",
		description: "当前日期与时间",
		data() {
			return {
				time: '',
				day: '',
				week:''
			}
		},
		mounted() {
			this.showTime()
			setInterval(()=>{
				this.showTime()
			},1000)
		},
		methods: {
			showTime(){
				this.time = this.$TOOL.dateFormat(new Date(), 'hh:mm:ss')
				this.day = this.$TOOL.dateFormat(new Date(), 'yyyy年MM月dd日')
				this.week = this.$TOOL.getWeekDay(new Date());
			},

		}
	}
</script>

<style scoped>
	.item-background {background: linear-gradient(to right, #8E54E9, #4776E6);color: #fff;height: 138px}
	.time h2 {font-size: 30px;}
</style>
