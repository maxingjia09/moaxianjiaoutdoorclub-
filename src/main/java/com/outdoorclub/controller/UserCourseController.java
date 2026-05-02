package com.outdoorclub.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.outdoorclub.model.entity.Usercourses;
import com.outdoorclub.service.UsercoursesService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

/**
 * 用户课程记录控制器
 */
@RestController
@RequestMapping("/user-course")
public class UserCourseController {

    @Resource
    private UsercoursesService usercoursesService;

    /**
     * 获取所有用户课程记录列表
     */
    @GetMapping("/list")
    public List<Usercourses> getAllUserCourses() {
        return usercoursesService.list();
    }

    /**
     * 根据用户ID获取课程记录列表
     */
    @GetMapping("/list/user/{userId}")
    public List<Usercourses> getUserCoursesByUserId(@PathVariable Long userId) {
        QueryWrapper<Usercourses> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("userid", userId);
        return usercoursesService.list(queryWrapper);
    }

    /**
     * 根据课程ID获取报名用户列表
     */
    @GetMapping("/list/course/{courseId}")
    public List<Usercourses> getUserCoursesByCourseId(@PathVariable Integer courseId) {
        QueryWrapper<Usercourses> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("courseid", courseId);
        return usercoursesService.list(queryWrapper);
    }

    /**
     * 根据ID获取用户课程记录详情
     */
    @GetMapping("/detail/{id}")
    public Usercourses getUserCourseById(@PathVariable Integer id) {
        return usercoursesService.getById(id);
    }

    /**
     * 创建用户课程记录（报名）
     */
    @PostMapping("/add")
    public boolean createUserCourse(@RequestBody Usercourses usercourses) {
        return usercoursesService.save(usercourses);
    }

    /**
     * 更新用户课程记录
     */
    @PutMapping("/update/{id}")
    public boolean updateUserCourse(@PathVariable Integer id, @RequestBody Usercourses usercourses) {
        usercourses.setId(id);
        return usercoursesService.updateById(usercourses);
    }

    /**
     * 删除用户课程记录
     */
    @DeleteMapping("/delete/{id}")
    public boolean deleteUserCourse(@PathVariable Integer id) {
        return usercoursesService.removeById(id);
    }

    /**
     * 批量删除用户课程记录
     */
    @DeleteMapping("/delete/batch")
    public boolean deleteUserCourses(@RequestBody List<Integer> ids) {
        return usercoursesService.removeByIds(ids);
    }

    /**
     * 根据状态查询用户课程记录
     */
    @GetMapping("/list/status/{status}")
    public List<Usercourses> getUserCoursesByStatus(@PathVariable String status) {
        QueryWrapper<Usercourses> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("status", status);
        return usercoursesService.list(queryWrapper);
    }
}
