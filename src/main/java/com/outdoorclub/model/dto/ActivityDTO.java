package com.outdoorclub.model.dto;

import lombok.Data;

import java.math.BigDecimal;

@Data
public class ActivityDTO {

    private String name;
    private String location;
    private String description;
    private String difficulty;
    private String duration;
    private BigDecimal price;
    private String image;

}
