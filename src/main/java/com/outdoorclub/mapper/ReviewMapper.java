package com.outdoorclub.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.outdoorclub.model.entity.Review;

import java.util.List;

public interface ReviewMapper extends BaseMapper<Review> {

    List<Review> selectByTargetIdAndType(Long targetId, String targetType);

}
