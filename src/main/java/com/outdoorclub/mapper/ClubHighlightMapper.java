package com.outdoorclub.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.outdoorclub.model.entity.ClubHighlight;

import java.util.List;

public interface ClubHighlightMapper extends BaseMapper<ClubHighlight> {

    List<ClubHighlight> selectByClubId(Long clubId);

}
