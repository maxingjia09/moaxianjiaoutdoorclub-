package com.outdoorclub.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.outdoorclub.model.entity.Activity;
import com.outdoorclub.model.dto.ActivityDTO;
import com.outdoorclub.model.vo.ActivityVO;

import java.util.List;

public interface ActivityService extends IService<Activity> {

    ActivityVO getActivityById(Long id);
    List<ActivityVO> getAllActivities();
    ActivityVO createActivity(ActivityDTO activityDTO);
    ActivityVO updateActivity(Long id, ActivityDTO activityDTO);
    void deleteActivity(Long id);

}
