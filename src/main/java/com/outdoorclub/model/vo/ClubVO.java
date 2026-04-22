package com.outdoorclub.model.vo;

import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

@Data
public class ClubVO {

    private Long id;
    private String name;
    private BigDecimal rating;
    private Integer reviewCount;
    private String image;
    private String founded;
    private String experience;
    private String guides;
    private String description;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
    private List<String> highlights;
    private List<RouteVO> routes;
    private List<GuideVO> goldGuides;
    private List<ReviewVO> reviews;

}
