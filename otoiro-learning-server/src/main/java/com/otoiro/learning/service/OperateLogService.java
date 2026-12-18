package com.otoiro.learning.service;

import com.otoiro.learning.pojo.OperateLog;
import com.otoiro.learning.pojo.PageResult;

public interface OperateLogService {

    /**
     * 分页查询操作日志
     */
    PageResult<OperateLog> page(Integer page, Integer pageSize);
}
