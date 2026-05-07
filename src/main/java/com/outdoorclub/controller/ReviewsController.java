package com.outdoorclub.controller;

import com.outdoorclub.model.entity.Reviews;
import com.outdoorclub.service.ReviewsService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 评价控制器 - 使用MyBatis Plus生成的Service
 */
@RestController
@RequestMapping("/reviews")
@Tag(name = "评价管理(MP)", description = "评价增删改查接口(MyBatis Plus)")
public class ReviewsController {

    @Autowired
    private ReviewsService reviewsService;

    @Operation(summary = "获取所有评价列表")
    @GetMapping("/list")
    public List<Reviews> getAllReviews() {
        return reviewsService.list();
    }

    @Operation(summary = "根据ID获取评价详情")
    @GetMapping("/detail/{id}")
    public Reviews getReviewById(
            @Parameter(description = "评价ID") @PathVariable Integer id) {
        return reviewsService.getById(id);
    }

    @Operation(summary = "新增评价")
    @PostMapping("/add")
    public Map<String, Object> createReview(@RequestBody Reviews review) {
        Map<String, Object> result = new HashMap<>();
        boolean saved = reviewsService.save(review);
        if (saved) {
            result.put("code", 200);
            result.put("message", "创建成功");
            result.put("data", review);
        } else {
            result.put("code", 500);
            result.put("message", "创建失败");
        }
        return result;
    }

    @Operation(summary = "更新评价")
    @PutMapping("/update/{id}")
    public Map<String, Object> updateReview(
            @Parameter(description = "评价ID") @PathVariable Integer id,
            @RequestBody Reviews review) {
        Map<String, Object> result = new HashMap<>();
        review.setId(id);
        boolean updated = reviewsService.updateById(review);
        if (updated) {
            result.put("code", 200);
            result.put("message", "更新成功");
            result.put("data", reviewsService.getById(id));
        } else {
            result.put("code", 500);
            result.put("message", "更新失败");
        }
        return result;
    }

    @Operation(summary = "删除评价")
    @DeleteMapping("/delete/{id}")
    public Map<String, Object> deleteReview(
            @Parameter(description = "评价ID") @PathVariable Integer id) {
        Map<String, Object> result = new HashMap<>();
        boolean removed = reviewsService.removeById(id);
        if (removed) {
            result.put("code", 200);
            result.put("message", "删除成功");
        } else {
            result.put("code", 500);
            result.put("message", "删除失败");
        }
        return result;
    }

    @Operation(summary = "根据活动ID获取评价列表")
    @GetMapping("/listByActivity/{activityId}")
    public List<Reviews> getReviewsByActivity(
            @Parameter(description = "活动ID") @PathVariable Integer activityId) {
        return reviewsService.lambdaQuery()
                .eq(Reviews::getActivityid, activityId)
                .list();
    }

    @Operation(summary = "根据俱乐部ID获取评价列表")
    @GetMapping("/listByClub/{clubId}")
    public List<Reviews> getReviewsByClub(
            @Parameter(description = "俱乐部ID") @PathVariable Integer clubId) {
        return reviewsService.lambdaQuery()
                .eq(Reviews::getClubid, clubId)
                .list();
    }

    @Operation(summary = "根据课程ID获取评价列表")
    @GetMapping("/listByCourse/{courseId}")
    public List<Reviews> getReviewsByCourse(
            @Parameter(description = "课程ID") @PathVariable Integer courseId) {
        return reviewsService.lambdaQuery()
                .eq(Reviews::getCourseid, courseId)
                .list();
    }

    @Operation(summary = "根据审核状态获取评价列表")
    @GetMapping("/listByStatus")
    public List<Reviews> getReviewsByStatus(
            @Parameter(description = "状态：pending/approved/rejected") @RequestParam String status) {
        return reviewsService.lambdaQuery()
                .eq(Reviews::getStatus, status)
                .list();
    }
}
