package com.outdoorclub.controller;

import com.outdoorclub.model.dto.ReviewDTO;
import com.outdoorclub.model.vo.ReviewVO;
import com.outdoorclub.service.ReviewService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

@RestController
@RequestMapping("/review")
public class ReviewController {

    @Resource
    private ReviewService reviewService;

    @GetMapping("/list")
    public List<ReviewVO> getReviewsByTargetIdAndType(
            @RequestParam Long targetId,
            @RequestParam String targetType) {
        return reviewService.getReviewsByTargetIdAndType(targetId, targetType);
    }

    @PostMapping("/add")
    public ReviewVO createReview(@RequestBody ReviewDTO reviewDTO) {
        return reviewService.createReview(reviewDTO);
    }

    @DeleteMapping("/delete/{id}")
    public void deleteReview(@PathVariable Long id) {
        reviewService.deleteReview(id);
    }

}
