package com.outdoorclub.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.outdoorclub.mapper.CourseMapper;
import com.outdoorclub.mapper.ReviewMapper;
import com.outdoorclub.model.entity.Course;
import com.outdoorclub.model.entity.Review;
import com.outdoorclub.model.dto.CourseDTO;
import com.outdoorclub.model.vo.CourseVO;
import com.outdoorclub.model.vo.ReviewVO;
import com.outdoorclub.service.CourseService;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.ArrayList;
import java.util.List;

@Service
public class CourseServiceImpl extends ServiceImpl<CourseMapper, Course> implements CourseService {

    @Resource
    private ReviewMapper reviewMapper;

    @Override
    public CourseVO getCourseById(Long id) {
        Course course = getById(id);
        if (course == null) {
            return null;
        }
        return convertToVO(course);
    }

    @Override
    public List<CourseVO> getAllCourses() {
        List<Course> courses = list();
        List<CourseVO> courseVOs = new ArrayList<>();
        for (Course course : courses) {
            courseVOs.add(convertToVO(course));
        }
        return courseVOs;
    }

    @Override
    public CourseVO createCourse(CourseDTO courseDTO) {
        Course course = new Course();
        BeanUtils.copyProperties(courseDTO, course);
        save(course);
        return convertToVO(course);
    }

    @Override
    public CourseVO updateCourse(Long id, CourseDTO courseDTO) {
        Course course = getById(id);
        if (course == null) {
            return null;
        }
        BeanUtils.copyProperties(courseDTO, course);
        updateById(course);
        return convertToVO(course);
    }

    @Override
    public void deleteCourse(Long id) {
        removeById(id);
    }

    private CourseVO convertToVO(Course course) {
        CourseVO courseVO = new CourseVO();
        BeanUtils.copyProperties(course, courseVO);
        List<Review> reviews = reviewMapper.selectByTargetIdAndType(course.getId(), "course");
        List<ReviewVO> reviewVOs = new ArrayList<>();
        for (Review review : reviews) {
            ReviewVO reviewVO = new ReviewVO();
            BeanUtils.copyProperties(review, reviewVO);
            reviewVOs.add(reviewVO);
        }
        courseVO.setReviews(reviewVOs);
        return courseVO;
    }

}
