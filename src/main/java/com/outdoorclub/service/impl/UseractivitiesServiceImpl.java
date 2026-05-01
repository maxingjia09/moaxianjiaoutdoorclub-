package com.outdoorclub.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.outdoorclub.model.entity.Useractivities;
import com.outdoorclub.service.UseractivitiesService;
import com.outdoorclub.mapper.UseractivitiesMapper;
import org.springframework.stereotype.Service;

/**
* @author DELL
* @description 针对表【useractivities(用户活动记录表)】的数据库操作Service实现
* @createDate 2026-05-01 17:48:15
*/
@Service
public class UseractivitiesServiceImpl extends ServiceImpl<UseractivitiesMapper, Useractivities>
    implements UseractivitiesService{

}




