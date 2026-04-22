package com.outdoorclub.controller;

import com.outdoorclub.model.dto.CourseDTO;
import com.outdoorclub.model.vo.CourseVO;
import com.outdoorclub.service.CourseService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

@RestController
@RequestMapping("/course")
public class CourseController {

    @Resource
    private CourseService courseService;

    @GetMapping("/list")
    public List<CourseVO> getAllCourses() {
        return courseService.getAllCourses();
    }

    @GetMapping("/detail/{id}")
    public CourseVO getCourseById(@PathVariable Long id) {
        return courseService.getCourseById(id);
    }

    @PostMapping("/add")
    public CourseVO createCourse(@RequestBody CourseDTO courseDTO) {
        return courseService.createCourse(courseDTO);
    }

    @PutMapping("/update/{id}")
    public CourseVO updateCourse(@PathVariable Long id, @RequestBody CourseDTO courseDTO) {
        return courseService.updateCourse(id, courseDTO);
    }

    @DeleteMapping("/delete/{id}")
    public void deleteCourse(@PathVariable Long id) {
        courseService.deleteCourse(id);
    }

}
