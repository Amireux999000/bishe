<template>
	<el-main>
		<el-row :gutter="15">
			<el-col :lg="8">
				<el-card shadow="never">
					<scEcharts height="300px" :option="option"></scEcharts>
				</el-card>
			</el-col>
			<el-col :lg="8">
				<el-card shadow="never">
					<scEcharts height="300px" :option="option2"></scEcharts>
				</el-card>
			</el-col>
			<el-col :lg="8">
				<el-card shadow="never">
					<scEcharts height="300px" :option="option3"></scEcharts>
				</el-card>
			</el-col>
			<el-col :lg="8">
				<el-card shadow="never">
					<scEcharts height="300px" :option="option4"></scEcharts>
				</el-card>
			</el-col>
		</el-row>
	</el-main>
</template>

<script>
import scEcharts from '@/components/scEcharts';
export default {
	name: 'chart',
	components: {
		scEcharts
	},
	data() {
		return {
			option: {},
			option2: {},
			option3: {},
			option4: {
				title: {
					text: '月询价量趋势',
					subtext: '月份询价单趋势分析',
				},
				grid: {
					top: '80px'
				},
				tooltip: {
					trigger: 'axis'
				}
			}
		}
	},
	mounted() {
		this.getBiInquiryByDeptPie();
		this.getBiInquiryByPayTypePie();
		this.getBiInquiryByAccountPie();
		this.getBiInquiryByMonthLine();
	},
	methods:{
		async getBiInquiryByDeptPie(){
			var res = await this.$API.crm.echarts.getBiInquiryByDeptPie.get();
			if (res.code == 200) {
				this.option = res.data;
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async getBiInquiryByPayTypePie(){
			var res = await this.$API.crm.echarts.getBiInquiryByPayTypePie.get();
			if (res.code == 200) {
				this.option2 = res.data;
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async getBiInquiryByAccountPie(){
			var res = await this.$API.crm.echarts.getBiInquiryByAccountPie.get();
			if (res.code == 200) {
				this.option3 = res.data;
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async getBiInquiryByMonthLine()
		{
			var res = await this.$API.crm.echarts.getBiInquiryByMonthLine.get();
			if (res.code == 200) {
				this.option4 = res.data;
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
	}
}
</script>

<style>
</style>
