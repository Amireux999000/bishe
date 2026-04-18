package com.core136.bean.archives;


import java.io.Serializable;
import java.util.List;

public class ArchivesDic implements Serializable {
    /**
     *
     */
    private static final long serialVersionUID = 1L;
    private String dicId;
    private Integer sortNo;
    private String code;
    private String name;
    private String parentId;
    private String status;
    private String keyValue;
    private transient List<ArchivesDic> children;
    private String createUser;
    private String createTime;
    private String orgId;

    public String getDicId() {
        return dicId;
    }

    public void setDicId(String dicId) {
        this.dicId = dicId;
    }

    public Integer getSortNo() {
        return sortNo;
    }

    public void setSortNo(Integer sortNo) {
        this.sortNo = sortNo;
    }

    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getParentId() {
        return parentId;
    }

    public void setParentId(String parentId) {
        this.parentId = parentId;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getKeyValue() {
        return keyValue;
    }

    public void setKeyValue(String keyValue) {
        this.keyValue = keyValue;
    }

	public List<ArchivesDic> getChildren() {
		return children;
	}

	public void setChildren(List<ArchivesDic> children) {
		this.children = children;
	}

	public String getCreateUser() {
        return createUser;
    }

    public void setCreateUser(String createUser) {
        this.createUser = createUser;
    }

    public String getCreateTime() {
        return createTime;
    }

    public void setCreateTime(String createTime) {
        this.createTime = createTime;
    }

    public String getOrgId() {
        return orgId;
    }

    public void setOrgId(String orgId) {
        this.orgId = orgId;
    }
}
