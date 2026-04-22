package com.outdoorclub.model.vo;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class ReviewVO {

    private Long id;
    private Long activityId;
    private String user;
    private String content;
    private Integer rating;
    private String date;
    private String status;
    private LocalDateTime createTime;

}
