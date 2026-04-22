package com.outdoorclub.model.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@TableName("courses")
public class Course {

    @TableId(type = IdType.AUTO)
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

}
