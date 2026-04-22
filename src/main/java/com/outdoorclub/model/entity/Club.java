package com.outdoorclub.model.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@TableName("clubs")
public class Club {

    @TableId(type = IdType.AUTO)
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

}
