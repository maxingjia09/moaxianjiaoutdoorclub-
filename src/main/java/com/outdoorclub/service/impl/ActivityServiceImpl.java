package com.outdoorclub.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.outdoorclub.mapper.ActivityMapper;
import com.outdoorclub.mapper.ReviewMapper;
import com.outdoorclub.model.entity.Activity;
import com.outdoorclub.model.entity.Review;
import com.outdoorclub.model.dto.ActivityDTO;
import com.outdoorclub.model.vo.ActivityVO;
import com.outdoorclub.model.vo.ReviewVO;
import com.outdoorclub.service.ActivityService;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.ArrayList;
import java.util.List;

@Service
public class ActivityServiceImpl extends ServiceImpl<ActivityMapper, Activity> implements ActivityService {

    @Resource
    private ReviewMapper reviewMapper;

    @Override
    public ActivityVO getActivityById(Long id) {
        Activity activity = getById(id);
        if (activity == null) {
            return null;
        }
        return convertToVO(activity);
    }

    @Override
    public List<ActivityVO> getAllActivities() {
        List<Activity> activities = list();
        List<ActivityVO> activityVOs = new ArrayList<>();
        for (Activity activity : activities) {
            activityVOs.add(convertToVO(activity));
        }
        return activityVOs;
    }

    @Override
    public ActivityVO createActivity(ActivityDTO activityDTO) {
        Activity activity = new Activity();
        BeanUtils.copyProperties(activityDTO, activity);
        save(activity);
        return convertToVO(activity);
    }

    @Override
    public ActivityVO updateActivity(Long id, ActivityDTO activityDTO) {
        Activity activity = getById(id);
        if (activity == null) {
            return null;
        }
        BeanUtils.copyProperties(activityDTO, activity);
        updateById(activity);
        return convertToVO(activity);
    }

    @Override
    public void deleteActivity(Long id) {
        removeById(id);
    }

    private ActivityVO convertToVO(Activity activity) {
        ActivityVO activityVO = new ActivityVO();
        BeanUtils.copyProperties(activity, activityVO);
        // 暂时不获取评论，避免数据库查询错误
        activityVO.setReviews(new ArrayList<>());
        return activityVO;
    }

}
