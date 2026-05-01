package com.outdoorclub.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.outdoorclub.model.entity.Clubs;
import com.outdoorclub.service.ClubsService;
import com.outdoorclub.mapper.ClubsMapper;
import org.springframework.stereotype.Service;

/**
* @author DELL
* @description 针对表【clubs(俱乐部表)】的数据库操作Service实现
* @createDate 2026-05-01 17:48:15
*/
@Service
public class ClubsServiceImpl extends ServiceImpl<ClubsMapper, Clubs>
    implements ClubsService{

}




