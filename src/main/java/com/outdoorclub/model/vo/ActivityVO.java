package com.outdoorclub.model.vo;

import lombok.Data;

import java.time.LocalDateTime;
import java.util.List;

@Data
public class ActivityVO {

    private Long id;
    private String name;
    private String type;
    private String location;
    private String description;
    private String difficulty;
    private String duration;
    private String altitude;
    private String height;
    private String image;
    private Integer maxParticipants;
    private Integer currentParticipants;
    private String status;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
    private List<ReviewVO> reviews;

}
