package com.outdoorclub.model.dto;

import lombok.Data;

import java.math.BigDecimal;

@Data
public class ClubDTO {

    private String name;
    private BigDecimal rating;
    private Integer reviewCount;
    private String image;
    private String founded;
    private String experience;
    private String guides;
    private String description;

}
