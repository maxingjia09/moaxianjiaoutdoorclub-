package com.outdoorclub.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.outdoorclub.model.entity.Course;
import com.outdoorclub.model.dto.CourseDTO;
import com.outdoorclub.model.vo.CourseVO;

import java.util.List;

public interface CourseService extends IService<Course> {

    CourseVO getCourseById(Long id);
    List<CourseVO> getAllCourses();
    CourseVO createCourse(CourseDTO courseDTO);
    CourseVO updateCourse(Long id, CourseDTO courseDTO);
    void deleteCourse(Long id);

}
