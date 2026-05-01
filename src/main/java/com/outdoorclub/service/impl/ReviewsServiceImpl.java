package com.outdoorclub.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.outdoorclub.model.entity.Reviews;
import com.outdoorclub.service.ReviewsService;
import com.outdoorclub.mapper.ReviewsMapper;
import org.springframework.stereotype.Service;

/**
* @author DELL
* @description 针对表【reviews(评价表)】的数据库操作Service实现
* @createDate 2026-05-01 17:48:15
*/
@Service
public class ReviewsServiceImpl extends ServiceImpl<ReviewsMapper, Reviews>
    implements ReviewsService{

}




