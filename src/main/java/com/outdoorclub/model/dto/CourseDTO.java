package com.outdoorclub.model.dto;

import lombok.Data;

import java.math.BigDecimal;

@Data
public class CourseDTO {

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

}
