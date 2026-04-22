package com.outdoorclub.model.vo;

import lombok.Data;

import java.math.BigDecimal;

@Data
public class RouteVO {

    private Long id;
    private Long clubId;
    private String name;
    private BigDecimal price;
    private String description;
    private String difficulty;
    private String duration;
    private String location;

}
