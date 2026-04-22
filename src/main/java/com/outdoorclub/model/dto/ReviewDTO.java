package com.outdoorclub.model.dto;

import lombok.Data;

@Data
public class ReviewDTO {

    private Long targetId;
    private String targetType;
    private String user;
    private String content;
    private Integer rating;
    private String date;

}
