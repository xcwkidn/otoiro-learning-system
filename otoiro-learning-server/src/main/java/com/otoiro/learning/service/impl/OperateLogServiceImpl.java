package com.otoiro.learning.service.impl;

import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.otoiro.learning.mapper.OperateLogMapper;
import com.otoiro.learning.pojo.OperateLog;
import com.otoiro.learning.pojo.PageResult;
import com.otoiro.learning.service.OperateLogService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class OperateLogServiceImpl implements OperateLogService {

    @Autowired
    private OperateLogMapper operateLogMapper;

    @Override
    public PageResult<OperateLog> page(Integer page, Integer pageSize) {
        PageHelper.startPage(page, pageSize);
        List<OperateLog> logList = operateLogMapper.list();
        Page<OperateLog> p = (Page<OperateLog>) logList;
        return new PageResult<>(p.getTotal(), p.getResult());
    }
}
