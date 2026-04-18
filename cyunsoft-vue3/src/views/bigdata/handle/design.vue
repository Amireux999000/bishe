<template>
	<div id="app">
		<VChartsDesigner :pro-id="proId"/>
	</div>
</template>

<script>
import VChartsDesigner from '@/components/charts/designer/index'
export default {
	name: 'Charts Designer',
	components: {
		VChartsDesigner,
	},
	data() {
		return {
			proId: this.$route.query.proId,
			fromConfig:{
				projectTitle:'',
				version:'',
				backgroundImage:'',
				backgroundColor:'',
				widgetList:[
						{
							itemKey:'',
							itemLeft:'0px',
							itemRight:'0px',
							itemType:'',
							echartsType:'',
							backgroundColor: '',
							api:'',


						}
				]
			}
		}
	},
	mounted() {

	},
	methods: {

	}
}
</script>

<style>
</style>
