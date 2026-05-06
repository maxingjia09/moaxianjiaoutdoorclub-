package com.outdoorclub.controller;

import com.outdoorclub.model.entity.Activities;
import com.outdoorclub.service.ActivitiesService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/activity")
@Tag(name = "活动管理", description = "活动增删改查接口")
public class ActivityController {

    @Autowired
    private ActivitiesService activitiesService;

    @Operation(summary = "获取所有活动列表")
    @GetMapping("/list")
    public List<Activities> getAllActivities() {
        return activitiesService.list();
    }

    @Operation(summary = "根据ID获取活动详情")
    @GetMapping("/detail/{id}")
    public Activities getActivityById(
            @Parameter(description = "活动ID") @PathVariable Integer id) {
        return activitiesService.getById(id);
    }

    @Operation(summary = "新增活动")
    @PostMapping("/add")
    public Map<String, Object> createActivity(@RequestBody Activities activity) {
        Map<String, Object> result = new HashMap<>();
        boolean saved = activitiesService.save(activity);
        if (saved) {
            result.put("code", 200);
            result.put("message", "创建成功");
            result.put("data", activity);
        } else {
            result.put("code", 500);
            result.put("message", "创建失败");
        }
        return result;
    }

    @Operation(summary = "更新活动")
    @PutMapping("/update/{id}")
    public Map<String, Object> updateActivity(
            @Parameter(description = "活动ID") @PathVariable Integer id,
            @RequestBody Activities activity) {
        Map<String, Object> result = new HashMap<>();
        activity.setId(id);
        boolean updated = activitiesService.updateById(activity);
        if (updated) {
            result.put("code", 200);
            result.put("message", "更新成功");
            result.put("data", activitiesService.getById(id));
        } else {
            result.put("code", 500);
            result.put("message", "更新失败");
        }
        return result;
    }

    @Operation(summary = "删除活动")
    @DeleteMapping("/delete/{id}")
    public Map<String, Object> deleteActivity(
            @Parameter(description = "活动ID") @PathVariable Integer id) {
        Map<String, Object> result = new HashMap<>();
        boolean removed = activitiesService.removeById(id);
        if (removed) {
            result.put("code", 200);
            result.put("message", "删除成功");
        } else {
            result.put("code", 500);
            result.put("message", "删除失败");
        }
        return result;
    }

    @Operation(summary = "批量删除活动")
    @DeleteMapping("/delete/batch")
    public Map<String, Object> deleteBatch(@RequestBody List<Integer> ids) {
        Map<String, Object> result = new HashMap<>();
        boolean removed = activitiesService.removeByIds(ids);
        if (removed) {
            result.put("code", 200);
            result.put("message", "批量删除成功");
        } else {
            result.put("code", 500);
            result.put("message", "批量删除失败");
        }
        return result;
    }
}
