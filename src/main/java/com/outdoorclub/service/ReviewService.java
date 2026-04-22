package com.outdoorclub.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.outdoorclub.model.entity.Review;
import com.outdoorclub.model.dto.ReviewDTO;
import com.outdoorclub.model.vo.ReviewVO;

import java.util.List;

public interface ReviewService extends IService<Review> {

    List<ReviewVO> getReviewsByTargetIdAndType(Long targetId, String targetType);
    ReviewVO createReview(ReviewDTO reviewDTO);
    void deleteReview(Long id);

}
