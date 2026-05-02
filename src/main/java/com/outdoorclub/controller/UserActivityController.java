package com.outdoorclub.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.outdoorclub.model.entity.Useractivities;
import com.outdoorclub.service.UseractivitiesService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

/**
 * 用户活动记录控制器
 */
@RestController
@RequestMapping("/user-activity")
public class UserActivityController {

    @Resource
    private UseractivitiesService useractivitiesService;

    /**
     * 获取所有用户活动记录列表
     */
    @GetMapping("/list")
    public List<Useractivities> getAllUserActivities() {
        return useractivitiesService.list();
    }

    /**
     * 根据用户ID获取活动记录列表
     */
    @GetMapping("/list/user/{userId}")
    public List<Useractivities> getUserActivitiesByUserId(@PathVariable Long userId) {
        QueryWrapper<Useractivities> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("userid", userId);
        return useractivitiesService.list(queryWrapper);
    }

    /**
     * 根据活动ID获取报名用户列表
     */
    @GetMapping("/list/activity/{activityId}")
    public List<Useractivities> getUserActivitiesByActivityId(@PathVariable Integer activityId) {
        QueryWrapper<Useractivities> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("activityid", activityId);
        return useractivitiesService.list(queryWrapper);
    }

    /**
     * 根据ID获取用户活动记录详情
     */
    @GetMapping("/detail/{id}")
    public Useractivities getUserActivityById(@PathVariable Integer id) {
        return useractivitiesService.getById(id);
    }

    /**
     * 创建用户活动记录（报名）
     */
    @PostMapping("/add")
    public boolean createUserActivity(@RequestBody Useractivities useractivities) {
        return useractivitiesService.save(useractivities);
    }

    /**
     * 更新用户活动记录
     */
    @PutMapping("/update/{id}")
    public boolean updateUserActivity(@PathVariable Integer id, @RequestBody Useractivities useractivities) {
        useractivities.setId(id);
        return useractivitiesService.updateById(useractivities);
    }

    /**
     * 删除用户活动记录
     */
    @DeleteMapping("/delete/{id}")
    public boolean deleteUserActivity(@PathVariable Integer id) {
        return useractivitiesService.removeById(id);
    }

    /**
     * 批量删除用户活动记录
     */
    @DeleteMapping("/delete/batch")
    public boolean deleteUserActivities(@RequestBody List<Integer> ids) {
        return useractivitiesService.removeByIds(ids);
    }

    /**
     * 根据状态查询用户活动记录
     */
    @GetMapping("/list/status/{status}")
    public List<Useractivities> getUserActivitiesByStatus(@PathVariable String status) {
        QueryWrapper<Useractivities> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("status", status);
        return useractivitiesService.list(queryWrapper);
    }
}
