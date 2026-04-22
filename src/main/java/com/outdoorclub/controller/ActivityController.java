package com.outdoorclub.controller;

import com.outdoorclub.model.vo.ActivityVO;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.List;

@RestController
@RequestMapping("/activity")
public class ActivityController {

    @GetMapping("/list")
    public List<ActivityVO> getAllActivities() {
        // 模拟数据，避免数据库连接错误
        List<ActivityVO> activities = new ArrayList<>();
        
        ActivityVO activity1 = new ActivityVO();
        activity1.setId(1L);
        activity1.setName("城市徒步探索");
        activity1.setDescription("探索城市的历史文化，感受城市的独特魅力");
        activity1.setImage("https://example.com/activity1.jpg");
        activity1.setLocation("城市中心广场");
        activity1.setType("徒步");
        activity1.setAltitude("100");
        activity1.setHeight("50");
        activity1.setMaxParticipants(50);
        activity1.setCurrentParticipants(25);
        activity1.setStatus("active");
        activity1.setDuration("3小时");
        activity1.setDifficulty("简单");
        activities.add(activity1);
        
        ActivityVO activity2 = new ActivityVO();
        activity2.setId(2L);
        activity2.setName("山地骑行");
        activity2.setDescription("在山间小道骑行，享受大自然的美景");
        activity2.setImage("https://example.com/activity2.jpg");
        activity2.setLocation("郊区山地公园");
        activity2.setType("骑行");
        activity2.setAltitude("500");
        activity2.setHeight("200");
        activity2.setMaxParticipants(30);
        activity2.setCurrentParticipants(15);
        activity2.setStatus("active");
        activity2.setDuration("6小时");
        activity2.setDifficulty("中等");
        activities.add(activity2);
        
        return activities;
    }

    @GetMapping("/detail/{id}")
    public ActivityVO getActivityById(@PathVariable Long id) {
        // 模拟数据
        ActivityVO activity = new ActivityVO();
        activity.setId(id);
        activity.setName("城市徒步探索");
        activity.setDescription("探索城市的历史文化，感受城市的独特魅力");
        activity.setImage("https://example.com/activity1.jpg");
        activity.setLocation("城市中心广场");
        activity.setType("徒步");
        activity.setAltitude("100");
        activity.setHeight("50");
        activity.setMaxParticipants(50);
        activity.setCurrentParticipants(25);
        activity.setStatus("active");
        activity.setDuration("3小时");
        activity.setDifficulty("简单");
        return activity;
    }

    @PostMapping("/add")
    public ActivityVO createActivity(@RequestBody ActivityVO activityVO) {
        // 模拟数据
        ActivityVO activity = new ActivityVO();
        activity.setId(3L);
        activity.setName(activityVO.getName());
        activity.setDescription(activityVO.getDescription());
        activity.setImage(activityVO.getImage());
        activity.setLocation(activityVO.getLocation());
        activity.setType(activityVO.getType());
        activity.setAltitude(activityVO.getAltitude());
        activity.setHeight(activityVO.getHeight());
        activity.setMaxParticipants(activityVO.getMaxParticipants());
        activity.setCurrentParticipants(0);
        activity.setStatus("active");
        activity.setDuration(activityVO.getDuration());
        activity.setDifficulty(activityVO.getDifficulty());
        return activity;
    }

    @PutMapping("/update/{id}")
    public ActivityVO updateActivity(@PathVariable Long id, @RequestBody ActivityVO activityVO) {
        // 模拟数据
        ActivityVO activity = new ActivityVO();
        activity.setId(id);
        activity.setName(activityVO.getName());
        activity.setDescription(activityVO.getDescription());
        activity.setImage(activityVO.getImage());
        activity.setLocation(activityVO.getLocation());
        activity.setType(activityVO.getType());
        activity.setAltitude(activityVO.getAltitude());
        activity.setHeight(activityVO.getHeight());
        activity.setMaxParticipants(activityVO.getMaxParticipants());
        activity.setCurrentParticipants(25);
        activity.setStatus("active");
        activity.setDuration(activityVO.getDuration());
        activity.setDifficulty(activityVO.getDifficulty());
        return activity;
    }

    @DeleteMapping("/delete/{id}")
    public void deleteActivity(@PathVariable Long id) {
        // 模拟删除操作
    }

}
