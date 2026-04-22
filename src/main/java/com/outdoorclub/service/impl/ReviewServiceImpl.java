package com.outdoorclub.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.outdoorclub.mapper.ReviewMapper;
import com.outdoorclub.model.entity.Review;
import com.outdoorclub.model.dto.ReviewDTO;
import com.outdoorclub.model.vo.ReviewVO;
import com.outdoorclub.service.ReviewService;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class ReviewServiceImpl extends ServiceImpl<ReviewMapper, Review> implements ReviewService {

    @Override
    public List<ReviewVO> getReviewsByTargetIdAndType(Long targetId, String targetType) {
        List<Review> reviews = baseMapper.selectByTargetIdAndType(targetId, targetType);
        List<ReviewVO> reviewVOs = new ArrayList<>();
        for (Review review : reviews) {
            ReviewVO reviewVO = new ReviewVO();
            BeanUtils.copyProperties(review, reviewVO);
            reviewVOs.add(reviewVO);
        }
        return reviewVOs;
    }

    @Override
    public ReviewVO createReview(ReviewDTO reviewDTO) {
        Review review = new Review();
        BeanUtils.copyProperties(reviewDTO, review);
        save(review);
        ReviewVO reviewVO = new ReviewVO();
        BeanUtils.copyProperties(review, reviewVO);
        return reviewVO;
    }

    @Override
    public void deleteReview(Long id) {
        removeById(id);
    }

}
