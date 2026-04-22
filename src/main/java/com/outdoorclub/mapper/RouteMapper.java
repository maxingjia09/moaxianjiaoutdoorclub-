package com.outdoorclub.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.outdoorclub.model.entity.Route;

import java.util.List;

public interface RouteMapper extends BaseMapper<Route> {

    List<Route> selectByClubId(Long clubId);

}
