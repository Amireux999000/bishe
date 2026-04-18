package com.core136.mapper.invite;

import com.core136.bean.invite.InviteDeposit;
import com.core136.common.dbutils.MyMapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

public interface InviteDepositMapper extends MyMapper<InviteDeposit> {
	/**
	 * 获取招标保证金列表
	* @param orgId 机构码
	 * @param dateQueryType 日期范围类型
	 * @param beginTime 开始时间
	 * @param endTime 结束时间
	 * @param entId
	 * @param status
	 * @param keyword
	 * @return
	 */
	List<Map<String,String>> getInviteDepositList(@Param(value="orgId")String orgId,@Param(value="dateQueryType")String dateQueryType,
												  @Param(value="beginTime")String beginTime,@Param(value="endTime")String endTime,
												  @Param(value="entId")String entId,@Param(value="status")String status,
												  @Param(value="keyword")String keyword);
}
