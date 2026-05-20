package com.outdoorclub.controller;

import com.outdoorclub.model.entity.Courses;
import com.outdoorclub.service.CoursesService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 课程控制器 - 使用MyBatis Plus生成的Service
 */
@RestController
@RequestMapping("/courses")
@Tag(name = "课程管理(MP)", description = "课程增删改查接口(MyBatis Plus)")
public class CoursesController {

    @Autowired
    private CoursesService coursesService;

    @Operation(summary = "获取所有课程列表")
    @GetMapping("/list")
    public List<Courses> getAllCourses() {
        return coursesService.list();
    }

    @Operation(summary = "根据ID获取课程详情")
    @GetMapping("/detail/{id}")
    public Courses getCourseById(
            @Parameter(description = "课程ID") @PathVariable Integer id) {
        return coursesService.getById(id);
    }

    @Operation(summary = "新增课程")
    @PostMapping("/add")
    public Map<String, Object> createCourse(@RequestBody Courses course) {
        Map<String, Object> result = new HashMap<>();
        try {
            boolean saved = coursesService.save(course);
            if (saved) {
                result.put("code", 200);
                result.put("message", "创建成功");
                result.put("data", course);
            } else {
                result.put("code", 500);
                result.put("message", "创建失败");
            }
        } catch (Exception e) {
            result.put("code", 500);
            result.put("message", "创建失败: " + e.getMessage());
            result.put("error", e.getClass().getSimpleName());
            e.printStackTrace();
        }
        return result;
    }

    @Operation(summary = "更新课程")
    @PutMapping("/update/{id}")
    public Map<String, Object> updateCourse(
            @Parameter(description = "课程ID") @PathVariable Integer id,
            @RequestBody Courses course) {
        Map<String, Object> result = new HashMap<>();
        try {
            course.setId(id);
            boolean updated = coursesService.updateById(course);
            if (updated) {
                result.put("code", 200);
                result.put("message", "更新成功");
                result.put("data", coursesService.getById(id));
            } else {
                result.put("code", 500);
                result.put("message", "更新失败");
            }
        } catch (Exception e) {
            result.put("code", 500);
            result.put("message", "更新失败: " + e.getMessage());
            result.put("error", e.getClass().getSimpleName());
            e.printStackTrace();
        }
        return result;
    }

    @Operation(summary = "删除课程")
    @DeleteMapping("/delete/{id}")
    public Map<String, Object> deleteCourse(
            @Parameter(description = "课程ID") @PathVariable Integer id) {
        Map<String, Object> result = new HashMap<>();
        try {
            // 先检查记录是否存在
            Courses existing = coursesService.getById(id);
            if (existing == null) {
                result.put("code", 404);
                result.put("message", "删除失败: 课程ID " + id + " 不存在");
                return result;
            }
            boolean removed = coursesService.removeById(id);
            if (removed) {
                result.put("code", 200);
                result.put("message", "删除成功");
            } else {
                result.put("code", 500);
                result.put("message", "删除失败: 数据库操作未生效");
            }
        } catch (Exception e) {
            result.put("code", 500);
            result.put("message", "删除失败: " + e.getMessage());
            result.put("error", e.getClass().getSimpleName());
            e.printStackTrace();
        }
        return result;
    }

    @Operation(summary = "根据状态获取课程列表")
    @GetMapping("/listByStatus")
    public List<Courses> getCoursesByStatus(
            @Parameter(description = "状态：draft/published/closed/cancelled") @RequestParam String status) {
        return coursesService.lambdaQuery()
                .eq(Courses::getStatus, status)
                .list();
    }

    @Operation(summary = "根据分类获取课程列表")
    @GetMapping("/listByCategory")
    public List<Courses> getCoursesByCategory(
            @Parameter(description = "分类") @RequestParam String category) {
        return coursesService.lambdaQuery()
                .eq(Courses::getCategory, category)
                .list();
    }
}
