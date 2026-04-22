package com.outdoorclub.model.vo;

import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

@Data
public class CourseVO {

    private Long id;
    private String name;
    private String image;
    private String shortDescription;
    private String difficulty;
    private String duration;
    private String prerequisites;
    private String targetAudience;
    private String category;
    private BigDecimal price;
    private String detailedDescription;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
    private List<ReviewVO> reviews;

}
