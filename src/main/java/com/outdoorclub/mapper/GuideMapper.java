package com.outdoorclub.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.outdoorclub.model.entity.Guide;

import java.util.List;

public interface GuideMapper extends BaseMapper<Guide> {

    List<Guide> selectByClubId(Long clubId);

}
