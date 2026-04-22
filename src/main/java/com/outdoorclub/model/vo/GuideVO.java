package com.outdoorclub.model.vo;

import lombok.Data;

import java.math.BigDecimal;

@Data
public class GuideVO {

    private Long id;
    private Long clubId;
    private String name;
    private String experience;
    private String specialties;
    private BigDecimal rating;
    private Integer activities;
    private String certifications;

}
